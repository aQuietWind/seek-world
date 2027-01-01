package seek.world.entity.entity.user;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class UserEntity {
    user_id;
            username;
    header_image_url;
            sex;
    signature;
            birthday;
    create_time;
            is_delete;
}
