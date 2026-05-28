-- ==========================================
-- 1. CLEANUP EXPORT (Drop tables if they exist)
-- ==========================================
DROP TABLE IF EXISTS public.tbl_software_discovered CASCADE;
DROP TABLE IF EXISTS public.tbl_hardware_inventory CASCADE;
DROP TABLE IF EXISTS public.tbl_license_entitlements CASCADE;

-- ==========================================
-- 2. CREATE SCHEMA TABLES
-- ==========================================

-- Table A: Hardware Inventory (Dimension Table)
CREATE TABLE public.tbl_hardware_inventory (
    device_id VARCHAR(50) PRIMARY KEY,
    hostname VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    operating_system VARCHAR(50)
);

-- Table B: License Entitlements (Dimension Table)
CREATE TABLE public.tbl_license_entitlements (
    product_name VARCHAR(100) PRIMARY KEY,
    vendor VARCHAR(50) NOT NULL,
    seats_purchased INT NOT NULL CHECK (seats_purchased >= 0),
    unit_cost_usd DECIMAL(10, 2) NOT NULL
);

-- Table C: Software Discovered (Fact Table with Foreign Keys)
CREATE TABLE public.tbl_software_discovered (
    scan_id SERIAL PRIMARY KEY,
    device_id VARCHAR(50) REFERENCES public.tbl_hardware_inventory(device_id),
    discovered_software_name VARCHAR(100),
    version_detected VARCHAR(50)
);

-- ==========================================
-- 3. INSERT REPOSITORY MOCK DATA
-- ==========================================

-- Insert Hardware Records
INSERT INTO public.tbl_hardware_inventory (device_id, hostname, department, operating_system) VALUES
('DEV-001', 'WS-LON-01', 'Engineering', 'Windows 11 Pro'),
('DEV-002', 'WS-LON-02', 'Engineering', 'Windows 11 Pro'),
('DEV-003', 'WS-NY-01', 'Finance', 'Windows 11 Pro'),
('DEV-004', 'SRV-DB-01', 'IT Infrastructure', 'RedHat Linux');

-- Insert License Entitlement Contracts
INSERT INTO public.tbl_license_entitlements (product_name, vendor, seats_purchased, unit_cost_usd) VALUES
('Microsoft Office 365 ProPlus', 'Microsoft', 2, 250.00),
('Oracle Database 19c Enterprise', 'Oracle', 1, 14250.00);

-- Insert Live Software Discovered Network Scans
-- Note: This is engineered to create an Oracle deficit (-3) and Microsoft deficit (-1)
INSERT INTO public.tbl_software_discovered (device_id, discovered_software_name, version_detected) VALUES
('DEV-001', 'Microsoft Office 365 ProPlus', '2302'),
('DEV-002', 'Microsoft Office 365 ProPlus', '2302'),
('DEV-003', 'MS Office 365 ProPlus', '2208'), -- Intentional messy text for ETL testing
('DEV-001', 'Oracle Database 19c Enterprise', '19.3'),
('DEV-002', 'Oracle DB 19c Enterprise', '19.3'),   -- Intentional messy text for ETL testing
('DEV-003', 'Oracle Database 19c Enterprise', '19.0'),
('DEV-004', 'Oracle Database 19c Enterprise', '19.5');