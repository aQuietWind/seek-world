package seek.world.server.user.register.service;

public interface RegisterService {
    public String otp(String phoneNumber);
    public void register(String phoneNumber,String opt,String password);
}
