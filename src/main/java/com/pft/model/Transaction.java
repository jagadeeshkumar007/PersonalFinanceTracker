package com.pft.model;

import java.util.Date;

public class Transaction {
	private int id;
	private int userId;
	private String userName;
	private String type; // INCM / EXPN / SVNG
	private double amount;
	private Date date;
	private Integer refId; // could point to income/expense/savings_contribution

	public int getId() {
		return id;
	}

	public void setId(int l) {
		this.id = l;
	}

	public int getUserId() {
		return userId;
	}

	public String getUserName() {
		return userName;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount2) {
		this.amount = amount2;
	}

	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

	public Integer getRefId() {
		return refId;
	}

	public void setRefId(Integer refId) {
		this.refId = refId;
	}

	// Getters and Setters
}