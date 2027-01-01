package seek.world.server.user.login.service.impl;

import org.springframework.stereotype.Service;
import seek.world.server.user.login.service.PasswordService;

@Service
public class PasswordServiceImpl implements PasswordService {
    @Override
    public String passwordUpdate(String newPassword, String otp) {
        return "";
    }

    @Override
    public String passwordUpdateGetOtp() {
        return "";
    }
}
