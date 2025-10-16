package com.pft.model;

import java.sql.Date;

public class Borrowing {

	private int borrowing_id;
	private int usr_id;
	private String lender_name;
	private double amount;
	private double amount_paid;

	public double getAmount_paid() {
		return amount_paid;
	}

	public void setAmount_paid(double amount_paid) {
		this.amount_paid = amount_paid;
	}

	private Date amount_return_date;
	private double interest_to_be_paid_monthly;

	// Getters and Setters
	public int getBorrowing_id() {
		return borrowing_id;
	}

	public void setBorrowing_id(int borrowing_id) {
		this.borrowing_id = borrowing_id;
	}

	public int getUsr_id() {
		return usr_id;
	}

	public void setUsr_id(int usr_id) {
		this.usr_id = usr_id;
	}

	public String getLender_name() {
		return lender_name;
	}

	public void setLender_name(String lender_name) {
		this.lender_name = lender_name;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public Date getAmount_return_date() {
		return amount_return_date;
	}

	public void setAmount_return_date(Date amount_return_date) {
		this.amount_return_date = amount_return_date;
	}

	public double getInterest_to_be_paid_monthly() {
		return interest_to_be_paid_monthly;
	}

	public void setInterest_to_be_paid_monthly(double interest_to_be_paid_monthly) {
		this.interest_to_be_paid_monthly = interest_to_be_paid_monthly;
	}

	@Override
	public String toString() {
		return "Borrowing{" + "borrowing_id=" + borrowing_id + ", usr_id=" + usr_id + ", lender_name='" + lender_name
				+ '\'' + ", amount=" + amount + ", amount_return_date=" + amount_return_date
				+ ", interest_to_be_paid_month=" + interest_to_be_paid_monthly + '}';
	}
}
