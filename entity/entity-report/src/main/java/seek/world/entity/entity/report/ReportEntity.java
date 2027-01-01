package seek.world.entity.entity.report;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ReportEntity {
    private Long reportId;
    private Long reportedUserId;
    private Long reportUserId;
    private Long handleAdminId;
    private String reportText;
    private String reportImageUrl;
    private OffsetDateTime createTime;
    private OffsetDateTime handleTime;
    private Boolean handled;
    private Boolean locked;
}
