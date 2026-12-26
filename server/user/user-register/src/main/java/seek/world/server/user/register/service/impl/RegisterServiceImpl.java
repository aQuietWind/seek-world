package seek.world.server.user.register.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import seek.world.server.user.register.mapper.RegisterMapper;
import seek.world.server.user.register.service.RegisterService;

@Service
public class RegisterServiceImpl implements RegisterService {

    private final RegisterMapper registerMapper;
    @Autowired
    public RegisterServiceImpl(RegisterMapper registerMapper) {
        this.registerMapper = registerMapper;
    }

    @Override
    public String opt(String phoneNumber) {
        return "";
    }

    @Override
    public void register(String phoneNumber, String opt, String password) {

    }
}
