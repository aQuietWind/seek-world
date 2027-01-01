package seek.world.entity.entity.suggestion;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class SuggestionEntity {
    private Long suggestionId;
    private Long suggestUserId;
    private Long handleAdminId;
    private String suggestionText;
    private String suggestionImageUrl;
    private OffsetDateTime createTime;
    private OffsetDateTime handleTime;
    private String handled;
    private String locked;
}
