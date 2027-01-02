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
    private String topic;
    private String imageUrlJson ;
    private Integer imageCount;
    private Integer likeCount;
    private Integer collectCount;
    private Integer commentCount;
    private Integer updateCount;
    private String updateTime;
    private OffsetDateTime createTime;
    private Boolean deleted;
}
