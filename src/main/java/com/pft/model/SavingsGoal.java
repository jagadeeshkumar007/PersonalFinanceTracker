package com.pft.model;

import java.math.BigDecimal;
import java.sql.Date;

public class SavingsGoal {

	private int svgId;
	private int svgAccId;
	private String svgName;
	private BigDecimal svgTargetAmount;
	private Date svgDeadline;
	private String svgDesc;
	private String svgAccName;

	// Getters and Setters

	public int getSvgId() {
		return svgId;
	}

	public void setSvgId(int svgId) {
		this.svgId = svgId;
	}

	public int getSvgAccId() {
		return svgAccId;
	}

	public void setSvgAccId(int svgAccId) {
		this.svgAccId = svgAccId;
	}

	public String getSvgName() {
		return svgName;
	}

	public void setSvgName(String svgName) {
		this.svgName = svgName;
	}

	public BigDecimal getSvgTargetAmount() {
		return svgTargetAmount;
	}

	public void setSvgTargetAmount(BigDecimal svgTargetAmount) {
		this.svgTargetAmount = svgTargetAmount;
	}

	public Date getSvgDeadline() {
		return svgDeadline;
	}

	public void setSvgDeadline(Date svgDeadline) {
		this.svgDeadline = svgDeadline;
	}

	public String getSvgDesc() {
		return svgDesc;
	}

	public void setSvgDesc(String svgDesc) {
		this.svgDesc = svgDesc;
	}

	public String getSvgAccName() {
		return svgAccName;
	}

	public void setSvgAccName(String svgAccName) {
		this.svgAccName = svgAccName;
	}
}
