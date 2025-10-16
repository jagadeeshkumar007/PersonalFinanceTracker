package com.pft.model;

import java.sql.Date;

public class Investment {
	private int id;
	private int userId;
	private String name;
	private double amount;
	private double currentValue;
	private Date investmentDate;
	private String description;

	public Investment(int id, int userId, String name, double amount, double currentValue, Date investmentDate,
			String description) {
		super();
		this.id = id;
		this.userId = userId;
		this.name = name;
		this.amount = amount;
		this.currentValue = currentValue;
		this.investmentDate = investmentDate;
		this.description = description;
	}

	public Investment() {
		super();
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public double getCurrentValue() {
		return currentValue;
	}

	public void setCurrentValue(double currentValue) {
		this.currentValue = currentValue;
	}

	public Date getInvestmentDate() {
		return investmentDate;
	}

	public void setInvestmentDate(Date investmentDate) {
		this.investmentDate = investmentDate;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	@Override
	public String toString() {
		return "Investment [id=" + id + ", userId=" + userId + ", name=" + name + ", amount=" + amount
				+ ", currentValue=" + currentValue + ", investmentDate=" + investmentDate + ", description="
				+ description + "]";
	}

	// Getters and Setters

}
