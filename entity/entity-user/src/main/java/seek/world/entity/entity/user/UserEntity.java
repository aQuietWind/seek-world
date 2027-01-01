package seek.world.entity.entity.user;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class UserEntity {
    private Long userId;
    private String username;
    private String headerImageUrl;
    private Integer sex;
    private String signature;
    private OffsetDateTime birthday;
    private OffsetDateTime createTime;
    private Boolean deleted;
}
