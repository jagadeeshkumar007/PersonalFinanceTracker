package com.pft.model;

import java.util.Date;

public class BorrowingPayment {

	private int borrowpayment_id;
	private int borrowing_id;
	private Date payment_date;
	private double amount_paid;

	public int getBorrowpayment_id() {
		return borrowpayment_id;
	}

	public void setBorrowpayment_id(int borrowpayment_id) {
		this.borrowpayment_id = borrowpayment_id;
	}

	public int getBorrowing_id() {
		return borrowing_id;
	}

	public void setBorrowing_id(int borrowing_id) {
		this.borrowing_id = borrowing_id;
	}

	public Date getPayment_date() {
		return payment_date;
	}

	public void setPayment_date(Date payment_date) {
		this.payment_date = payment_date;
	}

	public double getAmount_paid() {
		return amount_paid;
	}

	public void setAmount_paid(double amount_paid) {
		this.amount_paid = amount_paid;
	}

	// Default constructor

}
