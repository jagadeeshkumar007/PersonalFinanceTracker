package com.pft.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.InvestmentDao;
import com.pft.model.Investment;

@Service
public class InvestmentService {

	@Autowired
	private InvestmentDao investmentDao;

	public List<Investment> getUserInvestments(int userId) {
		return investmentDao.findAllByUserId(userId);
	}

	public void addInvestment(Investment investment) {
		investmentDao.save(investment);
	}

	public void updateInvestment(Investment investment) {
		investmentDao.update(investment);
	}

	public void deleteInvestment(int id) {
		investmentDao.delete(id);
	}
}
