package com.pft.model;

import java.math.BigDecimal;
import java.sql.Date;

public class SavingsContribution {

	private int svcId; // ID of the contribution (Primary Key)
	private int svgId; // The associated savings goal ID (Foreign Key)
	private BigDecimal amount; // Amount of contribution
	private Date svcDate; // Date of the contribution

	// Getters and Setters

	public int getSvcId() {
		return svcId;
	}

	public void setSvcId(int svcId) {
		this.svcId = svcId;
	}

	public int getSvgId() {
		return svgId;
	}

	public void setSvgId(int svgId) {
		this.svgId = svgId;
	}

	public BigDecimal getAmount() {
		return amount;
	}

	public void setAmount(BigDecimal amount) {
		this.amount = amount;
	}

	public Date getSvcDate() {
		return svcDate;
	}

	public void setSvcDate(Date svcDate) {
		this.svcDate = svcDate;
	}

	@Override
	public String toString() {
		return "SavingsContribution{" + "svcId=" + svcId + ", svgId=" + svgId + ", amount=" + amount + ", svcDate="
				+ svcDate + '}';
	}
}
