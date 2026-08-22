package com.crimsonlogic.logisticmanagementusingspringmvc.service.implementation;

import com.crimsonlogic.logisticmanagementusingspringmvc.dao.CustomerMapper;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.Customer;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.CustomerRegistration;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.UserAccount;
import com.crimsonlogic.logisticmanagementusingspringmvc.enumeration.Role;
import com.crimsonlogic.logisticmanagementusingspringmvc.exception.DuplicateResourceException;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.ICustomerService;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IUserAccountService;
import com.crimsonlogic.logisticmanagementusingspringmvc.validation.CustomerValidator;

import java.util.List;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CustomerService implements ICustomerService {

    private final CustomerMapper customerMapper;
    private final IUserAccountService userAccountService;
    private final PasswordEncoder passwordEncoder;
    private final CustomerValidator customerValidator;

    public CustomerService(
            CustomerMapper customerMapper,
            IUserAccountService userAccountService,
            PasswordEncoder passwordEncoder,
            CustomerValidator customerValidator) {

        this.customerMapper = customerMapper;
        this.userAccountService = userAccountService;
        this.passwordEncoder = passwordEncoder;
        this.customerValidator = customerValidator;
    }

    @Override
    @Transactional
    public void registerCustomer(CustomerRegistration registration) {

        // Create UserAccount
    	
    	customerValidator.validateRegistration(registration);
        UserAccount userAccount = new UserAccount();

        userAccount.setUsername(registration.getUsername());

        userAccount.setPassword(
                passwordEncoder.encode(registration.getPassword())
        );

        userAccount.setRole(Role.CUSTOMER);
        userAccount.setEnabled(true);

        userAccountService.createUserAccount(userAccount);

        // Create Customer
        Customer customer = new Customer();

        customer.setUserId(userAccount.getUserId());

        customer.setCustomerCode(
                "CUS_" + java.util.UUID.randomUUID()
        );

        customer.setFullName(registration.getFullName());
        customer.setEmail(registration.getEmail());
        customer.setPhone(registration.getPhone());
        customer.setAddress(registration.getAddress());
        customer.setStatus("ACTIVE");

        
        try {

        	customerMapper.insertCustomer(customer);

	    } catch (DuplicateKeyException e) {

	        throw new DuplicateResourceException(
	            "Customer username or email already exist"
	        );
	    }
    }

    @Override
    public Customer findById(Integer customerId) {
        return customerMapper.findById(customerId);
    }

    @Override
    public Customer findByUserId(Integer userId) {
        return customerMapper.findByUserId(userId);
    }

    @Override
    public Customer findByEmail(String email) {
        return customerMapper.findByEmail(email);
    }

    @Override
    public Customer findByCustomerCode(String customerCode) {
        return customerMapper.findByCustomerCode(customerCode);
    }
    @Override
    public Customer getLoggedInCustomer(String username) {
        return customerMapper.findByUsername(username);
    }
    @Override
    public List<Customer> getAllCustomers() {

        return customerMapper.findAll();
    }
}