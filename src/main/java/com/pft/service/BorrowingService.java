package com.pft.service;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

import com.pft.dao.BorrowingDao;
import com.pft.model.Borrowing;
import com.pft.model.BorrowingPayment;

@Service
public class BorrowingService {

	private BorrowingDao borrowingDao;

	// Constructor injection for BorrowingDao
	public BorrowingService(BorrowingDao borrowingDao) {
		this.borrowingDao = borrowingDao;
	}

	// Borrowing related methods
	public List<Borrowing> getBorrowingsByUserId(int userId) {
		return borrowingDao.findBorrowingsByUserId(userId);
	}

	public Borrowing getBorrowingById(int id) {
		return borrowingDao.findById(id);
	}

	public void saveBorrowing(Borrowing borrowing) {
		borrowingDao.save(borrowing);
	}

	public void updateBorrowing(int id, Borrowing borrowing) {
		borrowingDao.update(id, borrowing);
	}

	public void deleteBorrowing(int id) {
		borrowingDao.delete(id);
	}

	// BorrowingPayment related methods
	public List<BorrowingPayment> getPaymentsByBorrowingId(int borrowingId) {
		return borrowingDao.findByBorrowingId(borrowingId);
	}

	public BorrowingPayment getPaymentById(int paymentId) {
		return borrowingDao.findBorrowPaymentById(paymentId);
	}

	public void savePayment(BorrowingPayment borrowingPayment) {
		borrowingDao.save(borrowingPayment);
	}

	public List<BorrowingPayment> getAllPayments(int id) {
		return borrowingDao.findAll(id);
	}

	public double getTotalPaymentsForBorrowing(int borrowingId) {
		return borrowingDao.getTotalPaymentsForBorrowing(borrowingId);
	}

	public void deleteBorrowingPayment(int borrowpaymentId) {
		borrowingDao.deleteBorrowingPayment(borrowpaymentId);
	}

	public double getTotalBorrowed(int userId) {
		return borrowingDao.getTotalBorrowed(userId);
	}

	public Map<String, Double> getLenderNameAndAmounts(int userId) {
		return borrowingDao.getLenderNameAndAmounts(userId);
	}

}
