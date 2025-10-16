package com.pft.model;

public class Lending {
	private int lending_id;
	private int usr_id;
	private String borrower_name;
	private double amount;
	private java.sql.Date expected_return_date;
	private double interest_to_be_received_monthly;
	private double amount_received;

	public double getAmount_received() {
		return amount_received;
	}

	public void setAmount_received(double amount_received) {
		this.amount_received = amount_received;
	}

	// Getters and Setters
	public int getLending_id() {
		return lending_id;
	}

	public void setLending_id(int lending_id) {
		this.lending_id = lending_id;
	}

	public int getUsr_id() {
		return usr_id;
	}

	public void setUsr_id(int usr_id) {
		this.usr_id = usr_id;
	}

	public String getBorrower_name() {
		return borrower_name;
	}

	public void setBorrower_name(String borrower_name) {
		this.borrower_name = borrower_name;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public java.sql.Date getExpected_return_date() {
		return expected_return_date;
	}

	public void setExpected_return_date(java.sql.Date expected_return_date) {
		this.expected_return_date = expected_return_date;
	}

	public double getInterest_to_be_received_monthly() {
		return interest_to_be_received_monthly;
	}

	public void setInterest_to_be_received_monthly(double interest_to_be_received_monthly) {
		this.interest_to_be_received_monthly = interest_to_be_received_monthly;
	}

	@Override
	public String toString() {
		return "Lending [lending_id=" + lending_id + ", usr_id=" + usr_id + ", borrower_name=" + borrower_name
				+ ", amount=" + amount + ", expected_return_date=" + expected_return_date
				+ ", interest_to_be_received_monthly=" + interest_to_be_received_monthly + "]";
	}

}
