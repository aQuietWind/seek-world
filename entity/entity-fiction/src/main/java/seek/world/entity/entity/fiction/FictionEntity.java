package seek.world.entity.entity.fiction;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class FictionEntity {
    private Long fictionId;
    private Long userId;
    private String fictionName;
    private String fictionIntroduce;
    private String imageUrl;
    private String topic;
    private Double soccer;
    private Integer chapterCount;
    private Long wordCount;
    private Integer checkState;
    private OffsetDateTime lastUpdateTime;
    private OffsetDateTime createTime;
    private Boolean deleted;
}
