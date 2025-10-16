<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pft.model.Category" %>
<%@ page import="com.pft.model.Income" %>
<%@ page import="com.pft.util.MessagesDTO" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>New Income</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="<%=request.getContextPath() %>/js/xlsx.full.min.js"></script>
    
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #eef1f5;
            margin: 0;
            padding: 40px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        form {
            background-color: #ffffff;
            max-width: 600px;
            margin: 0 auto;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }
        formm {
            background-color: #ffffff;
            max-width: 600px;
            margin: 0 auto;
            
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333333;
        }

        select,
        input[type="text"],
        input[type="date"] {
            width: 100%;
            padding: 12px 14px;
            font-size: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        select:focus,
        input:focus {
            border-color: #3498db;
            outline: none;
        }

        #recurring-fields {
            padding: 20px;
            background-color: #f8f9fa;
            border: 1px solid #dcdcdc;
            border-radius: 6px;
            margin-top: 15px;
        }

        input[type="submit"] {
            background-color: #3498db;
            color: #ffffff;
            border: none;
            padding: 14px;
            font-size: 16px;
            border-radius: 6px;
            width: 100%;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        /* Table Styling */
        table {
            width: 100%;
            margin-top: 40px;
            border-collapse: collapse;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #3498db;
            color: white;
            font-size: 16px;
        }

        td {
            background-color: #f9f9f9;
            color: #333;
        }

        tr:nth-child(even) td {
            background-color: #f2f2f2;
        }

        tr:hover td {
            background-color: #e6f7ff;
            cursor: pointer;
        }

        .no-records {
            text-align: center;
            font-style: italic;
            color: #999;
        }
.toggle-btn {
    background-color: #34495e;
    color: white;
    border: none;
    padding: 10px 18px;
    margin: 0 10px;
    font-size: 15px;
    border-radius: 8px;
    cursor: pointer;
    transition: background-color 0.3s;
}

.toggle-btn:hover {
    background-color: #2c3e50;
}

.excel-upload-form {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
    padding: 20px;
    background-color: #ffffff;
    border: 1px solid #ccc;
    border-radius: 8px;
    max-width: 600px;
    margin: 0 auto;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

.custom-file-label {
    position: relative;
    overflow: hidden;
    display: inline-block;
    background-color: #ecf0f1;
    color: #34495e;
    padding: 10px 15px;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
    flex-grow: 1;
    text-align: left;
}

.custom-file-label input[type="file"] {
    position: absolute;
    left: 0;
    top: 0;
    opacity: 0;
    height: 100%;
    width: 100%;
    cursor: pointer;
}

#fileName {
    display: inline-block;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    max-width: 300px;
}

.excel-submit-btn {
    background-color: #2ecc71;
    color: white;
    border: none;
    padding: 10px 16px;
    font-size: 14px;
    font-weight: 600;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s;
}

.excel-submit-btn:hover {
    background-color: #27ae60;
}
.template-download {
    text-align: center;
    margin-top: 15px;
}

.download-template-btn {
    display: inline-block;
    padding: 10px 16px;
    background-color: #f39c12;
    color: white;
    font-weight: 600;
    border-radius: 6px;
    text-decoration: none;
    transition: background-color 0.3s;
}

.download-template-btn:hover {
    background-color: #e67e22;
}
.download-template-btn i,i {
    margin-right: 8px;
}

        
    </style>
</head>
<body>
<div style="text-align: right;">
  <a href="/PersonalFinanceTracker/income/incomeTransaction" style="
      background-color: #007bff;
      color: white;
      text-decoration: none;
      padding: 10px 20px;
      font-size: 14px;
      border-radius: 5px;
      display: inline-block;
      cursor: pointer;
  ">
    Go to Dashboard
  </a>
</div>

<h2>Add Income</h2>
<%
    MessagesDTO errorMessage = (MessagesDTO) request.getAttribute("messageDto");
    String success = (String) request.getAttribute("success"); // Capital Boolean for null-safe unboxing
    if (errorMessage != null && success!=null) {
%>
    <div style="display: flex; justify-content: center; margin-bottom: 20px;">
        <% if (success.equals("true")) { %>
            <div style="color: green; font-weight: bold; text-align: center;">
                <%= errorMessage.getSuccess() %>
            </div>
        <% } else { %>
            <div style="color: red; font-weight: bold; text-align: center;">
                <%= errorMessage.getFailed() %>
            </div>
        <% } %>
    </div>
<%
        session.removeAttribute("messageDto"); // use correct key here
        session.removeAttribute("success");
    }
%>

<div id="manual-form">
<form action="add" method="post" onsubmit="return validateTransactionForm()">

    <div class="form-group">
        <label for="typeSelect">Type</label>
        <select name="type" id="typeSelect">
            <option value="REGULAR">Regular</option>
            <option value="RECURRING">Recurring</option>
        </select>
    </div>

    <div class="form-group">
        <label for="category">Category</label>
        <select name="categoryId" id="category">
            <%
                List<Category> categories = (List<Category>) request.getAttribute("categories");
                if (categories != null) {
                    for (Category cat : categories) {
            %>
                <option value="<%= cat.getId() %>"><%= cat.getName() %></option>
            <%
                    }
                }
            %>
        </select>
    </div>

    <div class="form-group">
        <label for="amount">Amount</label>
        <input type="text" name="amount" id="amount" />
        <div id="amountError" style="color:red;"></div>
    </div>

    <div class="form-group">
        <label for="date">Date</label>
        <input type="date" name="date" id="date" />
        <div id="dateError" style="color:red;"></div>
    </div>

    <div class="form-group">
        <label for="description">Description</label>
        <input type="text" name="description" id="description" />
    </div>

    <div id="recurring-fields" style="display: none;">
        <div class="form-group">
            <label for="frequency">Frequency</label>
            <select name="frequency" id="frequency">
                <option value="DAIL">Daily</option>
                <option value="WKLY">Weekly</option>
                <option value="MNTH">Monthly</option>
            </select>
        </div>
    </div>

    <input type="submit" value="Submit" />
</form>

<script>
    function validateTransactionForm() {
        let isValid = true;

        // Clear previous error messages
        document.getElementById("amountError").textContent = "";
        document.getElementById("dateError").textContent = "";

        // Validate Amount
        const amount = parseFloat(document.getElementById("amount").value);
        if (isNaN(amount) || amount <= 0) {
            document.getElementById("amountError").textContent = "Amount must be greater than 0.";
            isValid = false;
        }

        // Validate Date (not in future)
        const inputDate = new Date(document.getElementById("date").value);
        const today = new Date();
       
        if (inputDate > today) {
            document.getElementById("dateError").textContent = "Date cannot be in the future.";
            isValid = false;
        }

        return isValid;
    }
</script>
</div>
<br>
<div style="text-align: center; margin-bottom: 20px;">
    <button type="button" class="toggle-btn" onclick="showManualForm()">Add Income Manually</button>
    <button type="button" class="toggle-btn" onclick="showExcelForm()">Upload via Excel</button>
</div>

<!-- Excel Upload Form -->
<div id="excel-form" style="display: none; text-align: center;">
<div>
    <form action="uploadIncomeExcel" method="post" enctype="multipart/form-data" class="excel-upload-form">
    <label for="excelUpload" class="custom-file-label">
        <span id="fileName">Choose Excel file...</span>
        <input type="file" id="excelUpload" name="file" accept=".xlsx/.xls" required onchange="updateFileName()" />
    </label>
    <button type="submit" class="excel-submit-btn"><i class="fa fa-upload"></i>Upload</button>
    </div><br>
    <div class="template-download">
    <a href="#" download id="download-template-btn" class="download-template-btn">
         <i class="fa fa-download"></i>Download Excel Template
    </a>
</div>
    
</form>

</div>
<script>
    document.getElementById("typeSelect").addEventListener("change", function () {
        document.getElementById("recurring-fields").style.display = this.value === "RECURRING" ? "block" : "none";
    });
    function showManualForm() {
        document.getElementById("manual-form").style.display = "block";
        document.getElementById("excel-form").style.display = "none";
    }

    function showExcelForm() {
        document.getElementById("manual-form").style.display = "none";
        document.getElementById("excel-form").style.display = "block";
    }
    function updateFileName() {
        const input = document.getElementById("excelUpload");
        const fileNameDisplay = document.getElementById("fileName");
        if (input.files.length > 0) {
            fileNameDisplay.textContent = input.files[0].name;
        } else {
            fileNameDisplay.textContent = "Choose Excel file...";
        }
    }
    document.getElementById('download-template-btn').addEventListener('click', function () {
        // Define headers for the template
        const headers = ["Type(Regular/Recurrent)", "category", "description", "date(mm-dd-yyyy)", "frequency(Random/DAIL/WKLY/MNTH/)", "Amount"];

        // Create a new worksheet with the headers
        const worksheet = XLSX.utils.aoa_to_sheet([headers]);

        // Create a new workbook with the worksheet
        const workbook = XLSX.utils.book_new();
        XLSX.utils.book_append_sheet(workbook, worksheet, "IncomeTemplate");

        // Generate Excel file and trigger the download
        XLSX.writeFile(workbook, "Income_Template.xlsx");
    });
    // Optional: Default to manual form on page load
    window.onload = () => {
        showManualForm();
    };
</script>
</body>
</html>
