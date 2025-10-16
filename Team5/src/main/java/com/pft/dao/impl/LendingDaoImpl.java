
package com.pft.dao.impl;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.pft.dao.LendingDao;
import com.pft.model.Lending;
import com.pft.model.LendingReceivedPayment;

@Repository
public class LendingDaoImpl implements LendingDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public long getMonthlyCount(int lendingId) {
		String sql = "select count(payment_id) from lending_received_payments where lending_id=? and extract(month from payment_date)=EXTRACT(MONTH FROM CURRENT_DATE)";
		return jdbcTemplate.queryForObject(sql, Long.class, lendingId);
	}

	@Override
	public List<Lending> getLendingsByUserId(int userId) {
		String sql = "SELECT * FROM lending WHERE usr_id = ?";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Lending.class), userId);
	}

	@Override
	public Lending getLendingById(int lendingId) {
		String sql = "SELECT * FROM lending WHERE lending_id = ?";
		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(Lending.class), lendingId);
	}

	@Override
	public void saveLending(Lending lending) {
		String sql = "INSERT INTO lending (usr_id, borrower_name, amount, expected_return_date, interest_to_be_received_monthly) VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, lending.getUsr_id(), lending.getBorrower_name(), lending.getAmount(),
				lending.getExpected_return_date(), lending.getInterest_to_be_received_monthly());
	}

	@Override
	public void deleteLendingPayment(int paymentId) {
		// Step 1: Get the payment amount and lending ID before deleting
		String query = "SELECT amount_received, lending_id FROM lending_received_payments WHERE payment_id = ?";
		Map<String, Object> result = jdbcTemplate.queryForMap(query, paymentId);

		BigDecimal amountReceived = (BigDecimal) result.get("amount_received");
		int lendingId = (Integer) result.get("lending_id");

		// Step 2: Delete the payment
		jdbcTemplate.update("DELETE FROM lending_received_payments WHERE payment_id = ?", paymentId);

		// Step 3: Decrease the amount_received in lending
		jdbcTemplate.update("UPDATE lending SET amount_received = amount_received - ? WHERE lending_id = ?",
				amountReceived, lendingId);
	}

	@Override
	public void deleteLending(int lendingId) {
		String sql = "DELETE FROM lending WHERE lending_id = ?";
		jdbcTemplate.update(sql, lendingId);
	}

	@Override
	public List<LendingReceivedPayment> getPaymentsByLendingId(int lendingId) {
		String sql = "SELECT * FROM lending_received_payments WHERE lending_id = ?";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(LendingReceivedPayment.class), lendingId);
	}

	@Override
	public void savePayment(LendingReceivedPayment payment) {
		String insertSql = "INSERT INTO lending_received_payments (lending_id, payment_date, amount_received) VALUES (?, ?, ?)";

		if (jdbcTemplate.update(insertSql, payment.getLending_id(), payment.getPayment_date(),
				payment.getAmount_received()) == 1) {
			// ✅ Increment the amount_received in lending table
			String updateLending = "UPDATE lending SET amount_received = amount_received + ? WHERE lending_id = ?";
			jdbcTemplate.update(updateLending, payment.getAmount_received(), payment.getLending_id());
		}
	}

	@Override
	public int updateLending(int lendingId, Lending lending) {
		// TODO Auto-generated method stub
		return jdbcTemplate.update(
				"update lending set borrower_name=?,amount=?,expected_return_date=?, interest_to_be_received_monthly=? where lending_id=?",
				lending.getBorrower_name(), lending.getAmount(), lending.getExpected_return_date(),
				lending.getInterest_to_be_received_monthly(), lendingId);
	}

	// @Override
	// public double getTotalLendingAmountByUserId(int userId) {
	// String sql = "SELECT COALESCE(SUM(amount), 0) FROM lending WHERE usr_id=?";
	// return jdbcTemplate.queryForObject(sql, Double.class, userId);
	// }

	@Override
	public double getTotalLendingAmountByUserId(int userId) {
		String sql = "SELECT COALESCE(SUM(amount), 0) FROM lending WHERE usr_id = ?";

		return jdbcTemplate.queryForObject(sql, Double.class, userId);

	}

	@Override
	public Map<String, Double> getBorrowerNameAndAmounts(int userId) {
		String sql = "SELECT borrower_name, amount FROM lending where usr_id=?";

		// Querying the database to get borrower name and amount as a Map
		return jdbcTemplate.query(sql, rs -> {
			Map<String, Double> resultMap = new HashMap<>();
			while (rs.next()) {
				String borrowerName = rs.getString("borrower_name");
				Double amount = rs.getDouble("amount");
				resultMap.put(borrowerName, amount);
			}
			return resultMap;
		}, userId);
	}

	@Override
	public double getTotalLendedAmount(int userId) {
		String sql = "SELECT COALESCE(SUM(amount), 0) FROM lending where usr_id=?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId);
	}

}
