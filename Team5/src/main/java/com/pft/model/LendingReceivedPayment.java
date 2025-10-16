package com.pft.model;

public class LendingReceivedPayment {

	private int payment_id;
	private int lending_id;
	private java.sql.Date payment_date;
	private double amount_received;

	// Getters and Setters
	public int getPayment_id() {
		return payment_id;
	}

	public void setPayment_id(int payment_id) {
		this.payment_id = payment_id;
	}

	public int getLending_id() {
		return lending_id;
	}

	public void setLending_id(int lending_id) {
		this.lending_id = lending_id;
	}

	public java.sql.Date getPayment_date() {
		return payment_date;
	}

	public void setPayment_date(java.sql.Date payment_date) {
		this.payment_date = payment_date;
	}

	public double getAmount_received() {
		return amount_received;
	}

	public void setAmount_received(double amount_received) {
		this.amount_received = amount_received;
	}
}
