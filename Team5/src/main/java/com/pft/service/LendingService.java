
package com.pft.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.LendingDao;
import com.pft.model.Lending;
import com.pft.model.LendingReceivedPayment;

@Service
public class LendingService {

	@Autowired
	private LendingDao lendingDao;

	public List<Lending> getLendingsByUserId(int userId) {
		return lendingDao.getLendingsByUserId(userId);
	}

	public Lending getLendingById(int lendingId) {
		return lendingDao.getLendingById(lendingId);
	}

	public void saveLending(Lending lending) {
		lendingDao.saveLending(lending);
	}

	public void deleteLending(int lendingId) {
		lendingDao.deleteLending(lendingId);
	}

	public List<LendingReceivedPayment> getPaymentsByLendingId(int lendingId) {
		return lendingDao.getPaymentsByLendingId(lendingId);
	}

	public void savePayment(LendingReceivedPayment payment) {
		lendingDao.savePayment(payment);
	}

	public void updateLending(int lendingId, Lending lending) {
		// TODO Auto-generated method stub
		lendingDao.updateLending(lendingId, lending);
	}

	public void deleteLendingPayment(int paymentId) {
		// Call DAO method to delete the lending payment by ID
		lendingDao.deleteLendingPayment(paymentId);
	}

	public double getTotalLendingAmountByUserId(int userId) {
		return lendingDao.getTotalLendingAmountByUserId(userId); // Delegates the call to the DAO layer
	}

	public Map<String, Double> getBorrowerNameAndAmounts(int userId) {
		return lendingDao.getBorrowerNameAndAmounts(userId);
	}

	// Method to fetch total lent amount
	public double getTotalLendedAmount(int userId) {
		return lendingDao.getTotalLendedAmount(userId);
	}

	public long getMonthlyCount(int lendingId) {
		return lendingDao.getMonthlyCount(lendingId);
	}

}
