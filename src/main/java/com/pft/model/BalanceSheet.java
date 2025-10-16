package com.pft.model;

import java.util.List;
import java.util.Map;

public class BalanceSheet {
	private Map<String, Double> accountBalances;
	private Double totalBalance;
	private Map<String, Double> bankLoans; // Bank name → loan amount
	private double totalLoans;
	private Map<String, Double> borrowings; // Lender name → borrowed amount
	private double totalBorrowed;
	private Map<String, Double> lendingData; // For Lending Data
	private double totalLended;
	private double totalAssetValue;

	public double getTotalAssetValue() {
		return totalAssetValue;
	}

	public void setTotalAssetValue(double totalAssetValue) {
		this.totalAssetValue = totalAssetValue;
	}

	public Map<String, Double> getBorrowings() {
		return borrowings;
	}

	public void setBorrowings(Map<String, Double> borrowings) {
		this.borrowings = borrowings;
	}

	public double getTotalBorrowed() {
		return totalBorrowed;
	}

	public void setTotalBorrowed(double totalBorrowed) {
		this.totalBorrowed = totalBorrowed;
	}

	public Map<String, Double> getBankLoans() {
		return bankLoans;
	}

	public void setBankLoans(Map<String, Double> bankLoans) {
		this.bankLoans = bankLoans;
	}

	public double getTotalLoans() {
		return totalLoans;
	}

	public void setTotalLoans(double totalLoans) {
		this.totalLoans = totalLoans;
	}

	public Map<String, Double> getAccountBalances() {
		return accountBalances;
	}

	public void setAccountBalances(Map<String, Double> accountBalances) {
		this.accountBalances = accountBalances;
	}

	public Double getTotalBalance() {
		return totalBalance;
	}

	public void setTotalBalance(Double totalBalance) {
		this.totalBalance = totalBalance;
	}

	public Map<String, Double> getLendingData() {
		return lendingData;
	}

	public void setLendingData(Map<String, Double> lendingData) {
		this.lendingData = lendingData;
	}

	public double getTotalLended() {
		return totalLended;
	}

	public void setTotalLended(double totalLended) {
		this.totalLended = totalLended;
	}

	private List<Asset> assets;

	public List<Asset> getAssets() {
		return assets;
	}

	public void setAssets(List<Asset> assets) {
		this.assets = assets;
	}

	private List<Investment> investments; // List to hold the investments

	public List<Investment> getInvestments() {
		return investments;
	}

	public void setInvestments(List<Investment> investments) {
		this.investments = investments;
	}

}
