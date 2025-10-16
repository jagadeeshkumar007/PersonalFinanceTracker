package com.pft.model;

public class Loan {
	private int loan_id, usr_id, tenure_period;
	String bank_name;
	double amount, amount_paid, amount_to_be_paid_monthly;

	public int getLoan_id() {
		return loan_id;
	}

	public void setLoan_id(int loan_id) {
		this.loan_id = loan_id;
	}

	public int getUsr_id() {
		return usr_id;
	}

	public void setUsr_id(int usr_id) {
		this.usr_id = usr_id;
	}

	public int getTenure_period() {
		return tenure_period;
	}

	public void setTenure_period(int tenure_period) {
		this.tenure_period = tenure_period;
	}

	public String getBank_name() {
		return bank_name;
	}

	public void setBank_name(String bank_name) {
		this.bank_name = bank_name;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public double getAmount_to_be_paid_monthly() {
		return amount_to_be_paid_monthly;
	}

	public double getAmount_paid() {
		return amount_paid;
	}

	public void setAmount_paid(double amount_paid) {
		this.amount_paid = amount_paid;
	}

	public void setAmount_to_be_paid_monthly(double amount_to_be_paid_monthly) {
		this.amount_to_be_paid_monthly = amount_to_be_paid_monthly;
	}

	@Override
	public String toString() {
		return "Loan [loan_id=" + loan_id + ", usr_id=" + usr_id + ", tenure_period=" + tenure_period + ", bank_name="
				+ bank_name + ", amount=" + amount + ", amount_to_be_paid_monthly=" + amount_to_be_paid_monthly + "]";
	}
}
