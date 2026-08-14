/* =========================================================================
 * Enterprise Practice: Elsamag IT Solutions
 * Author & Lead Technical Consultant: Samuel Chinwendu Agu
 * Project: SQL Enterprise Subquery Performance Engine
 * Objective: Dynamic aggregate benchmarking via innermost subquery execution
 * ========================================================================= */

SELECT
    InvoiceId,
    CustomerId,
    InvoiceDate,
    BillingCity,
    Total
FROM
    Invoices
WHERE
    Total > (
        -- Innermost subquery computes aggregate baseline in RAM
        SELECT AVG(Total)
        FROM Invoices
    )
ORDER BY
    Total DESC;
