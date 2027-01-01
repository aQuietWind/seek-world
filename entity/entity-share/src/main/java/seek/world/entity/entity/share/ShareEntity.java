package seek.world.entity.entity.share;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ShareEntity {
    private Long shareId;
    private Long userId;
    private String shareTitle;
    private String shareText;
    private String imageUrlJson ;
    private Integer imageCount;
    private String topic;
    private Integer checkState;
    private OffsetDateTime createTime;
    private Boolean deleted;
}
