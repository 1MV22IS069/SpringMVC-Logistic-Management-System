package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.DriverMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.DriverStatus;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.Role;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Driver;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.DriverRegistration;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IDriverService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IUserAccountService;
import com.crimsonlogic.logisticmanagementusingspringmvc.validation.DriverValidator;

import java.util.List;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class DriverService implements IDriverService {

	private final DriverMapper driverMapper;
	private final IUserAccountService userAccountService;
	private final PasswordEncoder passwordEncoder;
	private final DriverValidator driverValidator;

	public DriverService(DriverMapper driverMapper, IUserAccountService userAccountService,
			PasswordEncoder passwordEncoder, DriverValidator driverValidator) {

		this.driverMapper = driverMapper;
		this.userAccountService = userAccountService;
		this.passwordEncoder = passwordEncoder;
		this.driverValidator = driverValidator;
	}

	@Override
	@Transactional
	public void registerDriver(DriverRegistration registration) {

		driverValidator.validateRegistration(registration);

		UserAccount userAccount = new UserAccount();

		userAccount.setUsername(registration.getUsername());

		userAccount.setPassword(passwordEncoder.encode(registration.getPassword()));

		userAccount.setRole(Role.DRIVER);
		userAccount.setEnabled(true);

		userAccountService.createUserAccount(userAccount);

		Driver driver = new Driver();

		driver.setUserId(userAccount.getUserId());

		driver.setDriverCode("DRV_" + java.util.UUID.randomUUID());

		driver.setDriverName(registration.getDriverName());

		driver.setPhone(registration.getPhone());

		driver.setLicenseNumber(registration.getLicenseNumber());
		driver.setLicenseIssueDate(registration.getLicenseIssueDate());

		driver.setLicenseExpiryDate(registration.getLicenseExpiryDate());

		driver.setStatus(DriverStatus.ACTIVE);

		driver.setActive(true);

		
		try {

			driverMapper.insertDriver(driver);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "Driver username or licence number already exist"
	        );
	    }
	}

	@Override
	public List<Driver> getAllDrivers() {

		return driverMapper.findAll();
	}

	@Override
	public List<Driver> getAllActiveDrivers() {

		return driverMapper.findAllActive();
	}

	@Override
	public Driver getDriverById(Integer driverId) {

		return driverMapper.findById(driverId);
	}

	@Override
	public Driver getDriverByCode(String driverCode) {

		return driverMapper.findByCode(driverCode);
	}

	@Override
	public Driver getDriverByLicenseNumber(String licenseNumber) {

		return driverMapper.findByLicenseNumber(licenseNumber);
	}

	@Override
	public void updateDriver(Driver driver) {
		driverValidator.validateLicenseDates(driver.getLicenseIssueDate(), driver.getLicenseExpiryDate());

		driverMapper.update(driver);
	}

	@Override
	public void deactivateDriver(Integer driverId) {

		driverMapper.deactivate(driverId);
	}

	@Override
	public Driver getLoggedInDriver(String username) {

		return driverMapper.findByUsername(username);
	}

	@Override
	public List<Driver> getAvailableDrivers() {

		return driverMapper.findAvailableDrivers();
	}
}