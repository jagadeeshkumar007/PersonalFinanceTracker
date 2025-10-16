package com.pft.dao.rowmapper;



import com.pft.dto.BudgetDTO;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;

public class BudgetWithCategoryRowMapper implements RowMapper<BudgetDTO> {
    @Override
    public BudgetDTO mapRow(ResultSet rs, int rowNum) throws SQLException {
        BudgetDTO dto = new BudgetDTO();
        dto.setId(rs.getInt("id"));
        dto.setCategoryId(rs.getInt("category_id"));
        dto.setCategoryName(rs.getString("category_name"));
        dto.setAmount(rs.getDouble("amount"));
        dto.setMonth(rs.getString("month"));
        return dto;
    }
}
