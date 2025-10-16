package com.pft.dao.impl;

import java.math.BigDecimal;
import java.sql.PreparedStatement;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.SavingsGoalDAO;
import com.pft.model.SavingsContribution;
import com.pft.model.SavingsGoal;

@Repository
public class SavingsGoalDAOImpl implements SavingsGoalDAO {
	@Autowired
	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public long getMonthlyCount(int savingGoalId) {
		String sql = "select count(svc_id) from savings_contributions where svc_svg_id=? and extract(month from svc_date)=EXTRACT(MONTH FROM CURRENT_DATE)";
		return jdbcTemplate.queryForObject(sql, Long.class, savingGoalId);
	}

	@Override
	public void addSavingsGoal(SavingsGoal savingsGoal) {
		String sql = "INSERT INTO savings_goals (svg_acc_id, svg_name, svg_target_amount, svg_deadline, svg_desc,svg_acc_name) VALUES (?, ?, ?, ?, ?,?)";
		jdbcTemplate.update(sql, savingsGoal.getSvgAccId(), savingsGoal.getSvgName(), savingsGoal.getSvgTargetAmount(),
				savingsGoal.getSvgDeadline(), savingsGoal.getSvgDesc(), savingsGoal.getSvgAccName());
	}

	@Override
	public List<String> getBankAccountNames(int userId) {
		String sql = "SELECT acc_name FROM bank_accounts WHERE acc_usr_id = ?";
		return jdbcTemplate.queryForList(sql, new Object[] { userId }, String.class);
	}

	@Override
	public List<SavingsGoal> getAllSavingsGoals(int userId) {
		String sql = "SELECT * FROM savings_goals sg JOIN bank_accounts ba ON sg.svg_acc_id = ba.acc_id WHERE ba.acc_usr_id = ?";
		return jdbcTemplate.query(sql, new Object[] { userId }, (rs, rowNum) -> {
			SavingsGoal goal = new SavingsGoal();
			goal.setSvgId(rs.getInt("svg_id"));
			goal.setSvgAccId(rs.getInt("svg_acc_id"));
			goal.setSvgName(rs.getString("svg_name"));
			goal.setSvgTargetAmount(rs.getBigDecimal("svg_target_amount"));
			goal.setSvgDeadline(rs.getDate("svg_deadline"));
			goal.setSvgDesc(rs.getString("svg_desc"));
			goal.setSvgAccName(rs.getString("svg_acc_name"));
			return goal;
		});
	}

	@Override
	public void deleteSavingsGoal(int svgId) {
		String sql = "DELETE FROM savings_goals WHERE svg_id = ?";
		jdbcTemplate.update(sql, svgId);
	}

	@Override
	public void updateSavingsGoal(SavingsGoal savingsGoal) {
		String sql = "UPDATE savings_goals SET svg_name = ?, svg_target_amount = ?, svg_deadline = ?, svg_desc = ?, svg_acc_id = ? WHERE svg_id = ?";
		jdbcTemplate.update(sql, savingsGoal.getSvgName(), savingsGoal.getSvgTargetAmount(),
				savingsGoal.getSvgDeadline(), savingsGoal.getSvgDesc(), savingsGoal.getSvgAccId(),
				savingsGoal.getSvgId());
	}

	@Override
	public void addContribution(SavingsContribution contribution, int userId) {
		// 1. Insert into savings_contributions and get generated svc_id
		String sql1 = "INSERT INTO savings_contributions (svc_svg_id, svc_amount, svc_date) VALUES (?, ?, ?)";
		GeneratedKeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(connection -> {
			PreparedStatement ps = connection.prepareStatement(sql1, new String[] { "svc_id" });
			ps.setInt(1, contribution.getSvgId());
			ps.setBigDecimal(2, contribution.getAmount());
			ps.setDate(3, new java.sql.Date(contribution.getSvcDate().getTime()));
			return ps;
		}, keyHolder);

		// Get the generated svc_id
		int generatedContributionId = keyHolder.getKey().intValue();

		// 2. Insert into transactions using svc_id as txn_ref_id
		String sql2 = "INSERT INTO transactions (txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id) "
				+ "VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql2, userId, "SVNG", contribution.getAmount(),
				new java.sql.Date(contribution.getSvcDate().getTime()), generatedContributionId);

		// 3. Update the bank account balance
		String sql3 = "UPDATE bank_accounts SET acc_balance = acc_balance + ? "
				+ "WHERE acc_id = (SELECT svg_acc_id FROM savings_goals WHERE svg_id = ?)";
		jdbcTemplate.update(sql3, contribution.getAmount(), contribution.getSvgId());
	}

	@Override

	public List<SavingsContribution> getContributionsByGoalId(int svgId) {
		String sql = "SELECT * FROM savings_contributions WHERE svc_svg_id = ?";
		return jdbcTemplate.query(sql, new Object[] { svgId }, (rs, rowNum) -> {
			SavingsContribution contribution = new SavingsContribution();
			contribution.setSvcId(rs.getInt("svc_id"));
			contribution.setSvgId(rs.getInt("svc_svg_id"));
			contribution.setAmount(rs.getBigDecimal("svc_amount"));
			contribution.setSvcDate(rs.getDate("svc_date"));
			return contribution;
		});
	}

	@Override

	public BigDecimal getTotalContributionsByGoalId(int svgId) {
		String sql = "SELECT SUM(svc_amount) FROM savings_contributions WHERE svc_svg_id = ?";
		return jdbcTemplate.queryForObject(sql, new Object[] { svgId }, BigDecimal.class);
	}

	@Override
	public void deleteContribution(int svcId) {
		// 1. Fetch amount and svg_id before deletion (use BigDecimal for amount)
		String sqlFetch = "SELECT svc_amount, svc_svg_id FROM savings_contributions WHERE svc_id = ?";
		Map<String, Object> data = jdbcTemplate.queryForMap(sqlFetch, svcId);
		BigDecimal amount = (BigDecimal) data.get("svc_amount"); // Use BigDecimal here
		Integer svgId = (Integer) data.get("svc_svg_id");

		// 2. Delete contribution
		String sql1 = "DELETE FROM savings_contributions WHERE svc_id = ?";
		jdbcTemplate.update(sql1, svcId);

		// 3. Delete related transaction
		String sql2 = "DELETE FROM transactions WHERE txn_type = 'SVNG' AND txn_ref_id = ?";
		jdbcTemplate.update(sql2, svcId);

		// 4. Subtract the amount from acc_balance
		String sql3 = "UPDATE bank_accounts SET acc_balance = acc_balance - ? "
				+ "WHERE acc_id = (SELECT svg_acc_id FROM savings_goals WHERE svg_id = ?)";
		jdbcTemplate.update(sql3, amount, svgId); // Use BigDecimal here
	}

	@Override
	public void updateContribution(SavingsContribution contribution) {
		// 1. Fetch old amount
		String sqlOld = "SELECT svc_amount FROM savings_contributions WHERE svc_id = ?";
		Double oldAmount = jdbcTemplate.queryForObject(sqlOld, Double.class, contribution.getSvcId());

		// 2. Update the contribution record
		String sql1 = "UPDATE savings_contributions SET svc_amount = ?, svc_date = ? WHERE svc_id = ?";
		jdbcTemplate.update(sql1, contribution.getAmount(), contribution.getSvcDate(), contribution.getSvcId());

		// 3. Update transaction
		String sql2 = "UPDATE transactions SET txn_amount = ?, txn_date = ? "
				+ "WHERE txn_type = 'SVNG' AND txn_ref_id = ?";
		jdbcTemplate.update(sql2, contribution.getAmount(), contribution.getSvcDate(), contribution.getSvgId());

		// 4. Adjust the account balance based on the difference
		double difference = contribution.getAmount().doubleValue() - oldAmount;
		String sql3 = "UPDATE bank_accounts SET acc_balance = acc_balance + ? "
				+ "WHERE acc_id = (SELECT svg_acc_id FROM savings_goals WHERE svg_id = ?)";
		jdbcTemplate.update(sql3, difference, contribution.getSvgId());
	}

	public SavingsGoal getGoalById(int svgId) {
		String sql = "SELECT * FROM savings_goals WHERE svg_id = ?";
		return jdbcTemplate.queryForObject(sql, new Object[] { svgId }, (rs, rowNum) -> {
			SavingsGoal goal = new SavingsGoal();
			goal.setSvgId(rs.getInt("svg_id"));
			goal.setSvgAccId(rs.getInt("svg_acc_id"));
			goal.setSvgName(rs.getString("svg_name"));
			goal.setSvgTargetAmount(rs.getBigDecimal("svg_target_amount"));
			goal.setSvgDeadline(rs.getDate("svg_deadline"));
			goal.setSvgDesc(rs.getString("svg_desc"));
			goal.setSvgAccName(rs.getString("svg_acc_name"));
			return goal;
		});

	}

	@Override
	public SavingsContribution getContributionById(int svcId) {
		String sql = "SELECT * FROM savings_contributions WHERE svc_id = ?";
		return jdbcTemplate.queryForObject(sql, new Object[] { svcId }, (rs, rowNum) -> {
			SavingsContribution contribution = new SavingsContribution();
			contribution.setSvcId(rs.getInt("svc_id"));
			contribution.setSvgId(rs.getInt("svc_svg_id"));
			contribution.setAmount(rs.getBigDecimal("svc_amount"));
			contribution.setSvcDate(rs.getDate("svc_date"));
			return contribution;
		});
	}

	@Override

	public int getAmount(int svgId) {
		String sql = "SELECT svg_target_amount FROM savings_goals WHERE svg_id = ?";
		return jdbcTemplate.queryForObject(sql, new Object[] { svgId }, Integer.class);
	}

	@Override
	public void updateBankAccountByGoalName(String goalName, int newBankAccount) {
		String sql = "UPDATE savings_goals SET svg_acc_id = ? WHERE svg_name = ?";
		jdbcTemplate.update(sql, newBankAccount, goalName);
	}
}
