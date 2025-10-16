package com.pft.model;

public class BankAccount {
	private int accId;
	private int accUsrId;
	private String accName;
	private String accType;
	private double accBalance;

	// Getters and Setters
	public int getAccId() {
		return accId;
	}

	public void setAccId(int accId) {
		this.accId = accId;
	}

	public int getAccUsrId() {
		return accUsrId;
	}

	public void setAccUsrId(int accUsrId) {
		this.accUsrId = accUsrId;
	}

	public String getAccName() {
		return accName;
	}

	public void setAccName(String accName) {
		this.accName = accName;
	}

	public String getAccType() {
		return accType;
	}

	public void setAccType(String accType) {
		this.accType = accType;
	}

	public double getAccBalance() {
		return accBalance;
	}

	public void setAccBalance(double accBalance) {
		this.accBalance = accBalance;
	}
}