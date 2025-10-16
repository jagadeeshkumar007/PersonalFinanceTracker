package com.pft.util;

public class IncomeExpense {
	double income;
	double expense;

	public IncomeExpense(double income, double expense) {
		super();
		this.income = income;
		this.expense = expense;
	}

	public IncomeExpense() {
		super();
	}

	public double getIncome() {
		return income;
	}

	public void setIncome(double income) {
		this.income = income;
	}

	public double getExpense() {
		return expense;
	}

	public void setExpense(double expense) {
		this.expense = expense;
	}

}
