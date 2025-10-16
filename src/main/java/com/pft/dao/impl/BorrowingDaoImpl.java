package com.pft.dao.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.pft.dao.BorrowingDao;
import com.pft.model.Borrowing;
import com.pft.model.BorrowingPayment;

@Repository
public class BorrowingDaoImpl implements BorrowingDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public List<Borrowing> findBorrowingsByUserId(int userId) {
		return jdbcTemplate.query("SELECT * FROM borrowing WHERE usr_id = ?",
				new BeanPropertyRowMapper<>(Borrowing.class), userId);
	}

	@Override
	public Borrowing findById(int id) {
		return jdbcTemplate.queryForObject("SELECT * FROM borrowing WHERE borrowing_id = ?",
				new BeanPropertyRowMapper<>(Borrowing.class), id);
	}

	@Override
	public void save(Borrowing borrowing) {
		jdbcTemplate.update(
				"INSERT INTO borrowing (usr_id,lender_name, amount, amount_return_date, interest_to_be_paid_monthly) VALUES (?, ?, ?, ?,?)",
				borrowing.getUsr_id(), borrowing.getLender_name(), borrowing.getAmount(),
				borrowing.getAmount_return_date(), borrowing.getInterest_to_be_paid_monthly());
	}

	@Override
	public void update(int id, Borrowing borrowing) {
		jdbcTemplate.update(
				"UPDATE borrowing SET usr_id = ?, amount = ?, lender_name=?,amount_return_date = ?, interest_to_be_paid_monthly = ? WHERE borrowing_id = ?",
				borrowing.getUsr_id(), borrowing.getAmount(), borrowing.getLender_name(),
				borrowing.getAmount_return_date(), borrowing.getInterest_to_be_paid_monthly(), id);
	}

	@Override
	public void delete(int id) {
		jdbcTemplate.update("DELETE FROM borrowing WHERE borrowing_id = ?", id);

	}

	@Override
	public List<BorrowingPayment> findByBorrowingId(int borrowingId) {
		return jdbcTemplate.query("SELECT * FROM borrowing_payment WHERE borrowing_id = ?",
				new BeanPropertyRowMapper<>(BorrowingPayment.class), borrowingId);
	}

	@Override
	public BorrowingPayment findBorrowPaymentById(int paymentId) {
		return jdbcTemplate.queryForObject("SELECT * FROM borrowing_payment WHERE id = ?",
				new BeanPropertyRowMapper<>(BorrowingPayment.class), paymentId);
	}

	// Delete a borrowing payment
	@Override
	public void deleteBorrowingPayment(int borrowpaymentId) {
		// First, retrieve the amount_paid for the payment being deleted
		String getAmountPaidQuery = "SELECT amount_paid FROM borrowing_interest_payments WHERE borrowpayment_id = ?";
		Double amountPaid = jdbcTemplate.queryForObject(getAmountPaidQuery, Double.class, borrowpaymentId);

		if (amountPaid != null) {
			// Now, delete the payment from borrowing_interest_payments
			String deletePaymentQuery = "DELETE FROM borrowing_interest_payments WHERE borrowpayment_id = ?";
			jdbcTemplate.update(deletePaymentQuery, borrowpaymentId);

			// Update the amount_paid in the borrowing table by subtracting the deleted payment amount
			String updateBorrowingQuery = "UPDATE borrowing SET amount_paid = amount_paid - ? WHERE borrowing_id = (SELECT borrowing_id FROM borrowing_interest_payments WHERE borrowpayment_id = ?)";
			jdbcTemplate.update(updateBorrowingQuery, amountPaid, borrowpaymentId);
		}
	}

	@Override

	public void save(BorrowingPayment borrowingPayment) {
		// Insert payment into borrowing_interest_payments table
		int count = jdbcTemplate.update(
				"INSERT INTO borrowing_interest_payments (borrowing_id, payment_date, amount_paid) VALUES (?, ?, ?)",
				borrowingPayment.getBorrowing_id(), borrowingPayment.getPayment_date(),
				borrowingPayment.getAmount_paid());

		// Update the amount_paid in the borrowing table, not the amount column
		if (count != 0) {
			jdbcTemplate.update("UPDATE borrowing SET amount_paid = amount_paid + ? WHERE borrowing_id = ?",
					borrowingPayment.getAmount_paid(), borrowingPayment.getBorrowing_id());
		}
	}

	@Override
	public List<BorrowingPayment> findAll(int id) {
		return jdbcTemplate.query("SELECT * FROM borrowing_interest_payments where borrowing_id=?",
				new BeanPropertyRowMapper<>(BorrowingPayment.class), id);
	}

	@Override
	public double getTotalPaymentsForBorrowing(int borrowingId) {
		Double total = jdbcTemplate.queryForObject(
				"SELECT COALESCE(SUM(amount_paid), 0) FROM borrowing_interest_payments WHERE borrowing_id = ?",
				Double.class, borrowingId);
		return total != null ? total : 0;
	}

	@Override
	public double getTotalBorrowed(int userId) {
		String sql = "SELECT COALESCE(SUM(amount), 0) FROM borrowing where usr_id=?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId);
	}

	@Override
	public Map<String, Double> getLenderNameAndAmounts(int userId) {
		String sql = "SELECT lender_name, amount FROM borrowing where usr_id=?";

		return jdbcTemplate.query(sql, rs -> {
			Map<String, Double> result = new HashMap<>();
			while (rs.next()) {
				result.put(rs.getString("lender_name"), rs.getDouble("amount"));
			}
			return result;
		}, userId);
	}

}
