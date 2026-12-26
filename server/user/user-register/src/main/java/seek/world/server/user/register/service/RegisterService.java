package seek.world.server.user.register.service;

public interface RegisterService {
    public String opt(String phoneNumber);
    public void register(String phoneNumber,String opt,String password);
}
