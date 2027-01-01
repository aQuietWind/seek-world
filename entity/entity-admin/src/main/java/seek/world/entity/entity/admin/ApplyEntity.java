package seek.world.entity.entity.admin;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ApplyEntity {
    private Long applyId;
    private String applicantName;
    private String applicantPhoneNumber;
    private String applicantIdCard;
    private String applicantImageUrl;
    private OffsetDateTime createTime;
    private Boolean replied;
    private Boolean agreed;
}
