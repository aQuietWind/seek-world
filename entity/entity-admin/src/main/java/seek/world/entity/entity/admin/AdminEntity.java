package seek.world.entity.entity.admin;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class AdminEntity {
    private Long adminId;
    private String adminName;
    private String phoneNumber;
    private String idCard;
    private String imageUrl;
    private OffsetDateTime createTime;
    private OffsetDateTime resignTime;
    private Boolean resigned;
}
