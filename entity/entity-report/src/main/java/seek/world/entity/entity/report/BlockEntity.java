package seek.world.entity.entity.report;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class BlockEntity {
    private Long blockId;
    private Long blockedUserId;
    private Long blockAdminId;
    private Integer blockHours;
    private String blockText;
    private OffsetDateTime endTime;
    private OffsetDateTime createTime;
    private Boolean released;
}
