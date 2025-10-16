package com.pft.model;

import java.sql.Date;

public class ExpenseTransaction {
	private int id;
	private int userId;
	private int categoryId;
	private double amount;
	private String type;
	private Date date;
	private String frequency;
	private String description;

	public ExpenseTransaction() {
		// TODO Auto-generated constructor stub
	}

	// Getters and Setters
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

	public double getAmount() {
		return amount;
	}

	public int getCategoryId() {
		return categoryId;
	}

	public void setCategoryId(int categoryId) {
		this.categoryId = categoryId;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

	public String getFrequency() {
		return frequency;
	}

	public void setFrequency(String frequency) {
		this.frequency = frequency;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	@Override
	public String toString() {
		return "IncomeTransaction [id=" + id + ", userId=" + userId + ", categoryId=" + categoryId + ", amount="
				+ amount + ", type=" + type + ", date=" + date + ", frequency=" + frequency + ", description="
				+ description + "]";
	}

}
