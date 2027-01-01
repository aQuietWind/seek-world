package seek.world.entity.entity.share;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class SeriesEntity {
    private Long seriesId;
    private Long userId;
    private String seriesName;
    private String seriesIntroduce;
    private Integer storyCount;
    private OffsetDateTime lastUpdateTime;
    private OffsetDateTime createTime;
    private Boolean deleted;
}
