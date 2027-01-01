package seek.world.entity.entity.chat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ChatMessageEntity {
    private Long messageId;
    private Long roomId;
    private Long userId;
    private String messageText;
    private String imageUrl;
    private OffsetDateTime createTime;
    private Boolean withdraw;
}
