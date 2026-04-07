package com.fashionsearch.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class ImageResponse {

    @JsonProperty("image_base64")
    private String imageBase64;

    @JsonProperty("mime_type")
    private String mimeType;
}