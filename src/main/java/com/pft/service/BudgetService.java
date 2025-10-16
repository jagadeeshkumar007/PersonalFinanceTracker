package com.pft.service;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.BudgetDao;
import com.pft.dao.ExpenseDao;
import com.pft.model.Budget;
import com.pft.model.Expense;

@Service
public class BudgetService {

    @Autowired
    private BudgetDao budgetDao;

    @Autowired
    private ExpenseDao expenseDao;

    public void addBudget(Budget budget) {
        budgetDao.addBudget(budget);
    }

    public Budget getBudgetById(int id) {
        return budgetDao.getBudgetById(id);
    }

    public List<Budget> getBudgetsByUserId(int userId) {
        return budgetDao.getBudgetsByUserId(userId);
    }

    public void updateBudget(Budget budget) {
        budgetDao.updateBudget(budget);
    }

    public void deleteBudget(int id) {
        budgetDao.deleteBudget(id);
    }

    // Method to fetch the budget for a specific category and month
    public Budget getBudgetByCategoryAndMonth(int userId, int categoryId, Date month) {
        return budgetDao.getBudgetByCategoryAndMonth(userId, categoryId, month);
    }

    // Method to calculate the total expenses for a specific category and month
    public double getTotalExpenses(int userId, int categoryId, LocalDate month) {
        List<Expense> expenses = expenseDao.findByUserIdAndMonth(userId, month.getYear(),month.getMonthValue());
        double totalExpense = 0.0;

        for (Expense expense : expenses) {
        	if(expense.getCategoryId()==categoryId)
        		totalExpense += expense.getAmount();
        }

        return totalExpense;
    }
    
}
