package seek.world.entity.entity.suggestion;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class SuggestionEntity {
    suggestion_id
            suggest_user_id
    handle_admin_id
            suggestion_text
    suggestion_image_url
            create_time
    handle_time
            is_handle
    is_lock
}
