package com.pft.util;

import com.fasterxml.jackson.annotation.JsonProperty;

public class MessagesDTO {

	@JsonProperty("success")
	private String success;

	@JsonProperty("failed")
	private String failed;

	public String getSuccess() {
		return success;
	}

	public void setSuccess(String success) {
		this.success = success;
	}

	public String getFailed() {
		return failed;
	}

	public void setFailed(String failed) {
		this.failed = failed;
	}

}