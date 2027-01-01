package seek.world.entity.entity.report;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class WarnEntity {
    private Long warnId;
    private Long warnedUserId;
    private Long warnAdminId;
    private String warnText;
    private OffsetDateTime createTime;
}
