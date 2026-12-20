Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759413;
	b=uCAfJqUwUvyBJejXgON9hrAFnPqAANljtz8/giedt4hjzO7XxXA/WVvDvWyOBPyVFQXc
	 mXN+ZUkI/6Qq8KoTtKKy0xbp76JKy7zAFBf6x5ET0KIzZGbm4XHWH2Qgwe+EX2G0yV3ZF
	 wMAnViUJoF3ca7QYGowYq7I3n1c5t/SoaWipP8LbbM1A1RS+LWC0QpCklxj8NCPQ1BkWD
	 IE88KtjhMyAJMbgxCoA7x5wZOfeDb0dI7K/+R0XLVBW/vIijScAEQLQrXYRoMtxC1u+Rg
	 zJUV+c23Si1pBZF8ftvwRe7nJpE1H+Ai24OMJFIUbluhhyPLzK6I3sCO7fU7vWgFcjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
	b=JYyil8g0Qnz9qSn4Te+c8mO3fSEoWomXejzsKZo6jPzMMTtJHic/REl3rMLRGT/+A27g
	 KXuUqZlOT43uZPhdlgrHgf5uWunCeq0FstWLsSxKVZt4DuGeHBSrZjlTmB2ggOsaD1KUp
	 a2t+BVPMS4oGlqcQa1tFFmkwScSd5XZgQ5TM5S69LcKutlvlW2kPrKEmf9N5/olrVzV0j
	 oWdh7HUuFxoK689hP1huASIL4wOq7vLvURMxfmt70PmeNZeZsQ+yQKI+tVY+asG976uGZ
	 fad5fxYJaLafeamZeSBpH0TzjXrd/PxUIQ5Ol64EvkCx+1l52OnvT1N95VPtmu/mr+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PCyV/rED";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9991606A32F
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 09:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9991606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCyV/rED
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23caebb97so1160126b3a.3
        for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 01:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759412; x=1798364212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=PCyV/rEDpQYNQ7P54gjAw9sSySuow3LOy4r7/BhWFO0CYqBnm+3CK2L/98A9HfhWrt
         S/otHgXOW/yW3UOhIxV3Ii6tN4/QnqXMMiUhLYdBiLuUAHGXbieS/elumu2S2ALmluiF
         hN4Woa0aOZ47kFT06aXXLp8rFTtkE7LKPJGtj2aSNXnlr1az+fjjwmSLMgvp4H6NCRMj
         reiqqxDC8xtAMtjNDCa3Od4fTD7eFVp2lECjiZUWw485UIEEW+rRjixoMVq0juxPGLiI
         SxFZxp4IvimvA5px2ebMNKCX/UqhlO9se8LchUMLuuAcR1d3XbGx+kFAyuzEFpNGhFcJ
         NgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759412; x=1798364212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=2BVM2VjgCuft1ODZT6KVyVwDf6SS0j6UCDFWM7dDMesWQeX1Lec3IzGbqcQvx6szVs
         OKd7L4XuzyGbaoGruZ4aV90LgJum59uSloGR8AmI7OjD/eTqwJlgdzVy/DlsP1Auf5iN
         wr9b5QNVtZcNKf+bqltFS+vUtInYxS1ot/wKxDKDplmjthUWkni/4kqgtHDhwPKNyQem
         DFSVCxgfy2QyVHOJWkKG5glzsJ4l2kiESCDOpeHtoFjXUvSxDU0CMcPLVmkbTueOv3HK
         xQHXWgmXEsoZNN/egSkxpmaRugHes9rOFQrg0y7XYGrSlCWMWrhQIpvVYk/UaqDKvPH6
         P7uQ==
X-Forwarded-Encrypted: i=1; AL+hErEpjIG6pG6CbKEGQqZXcI5cP+urvsXaBiTQDBY4D51bRM9gnzLup9lq8rEv8wv3/M282ZPQtf+TVJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZvPsMoesb2aCGHadPXs/JQVqzLn54q0U4EzKcqz3f/XUXW3jX
	wso31mXQh0OaSo9YIWRWDim/Tc0zylAK0dg4U4kp3+0IGoID4mWPA0FV
X-Gm-Gg: AZFdTZcZs5FK101yoEK8W3MasXaqZUJ2PlA+zMc5b4aRPI6gUagAtAB10B+ixfqmW4k
	YsfjrywQQWDyW6UaEYU2h30oNwvhiW1FcOmt7E24fk8tSd7vopKA/ObDRsE0WrtuX6Rb+Rt9dgo
	uNQDj8naqnsJb1Dx46chqMC0WN1ufWrSjCxDHjYEBRS/n2GS205TNwFAhRtTzNZhZxwSnaa4ga9
	wFK416cmnNT8QeMerGWXweGsqf8331pI730HbGxRaCaOeuLvCkTXzE8FRGBQBytrIujAUqRy0ab
	wUO87aYNTp1ACsEpAEa7T9m2jtHFLwf76Ifv4bEa4xZRgU6wdrCeMYEtXzKc1DOTG7DOcIIGcjM
	lXezSiGDgbr0fh41Hh6fMbZuXfeO8+SzHKZMDYLzWRofG02wcKevdwnpvxT0t2xgf0l4bk5pHcx
	Qw5GcVhtSo3Mb2l0lDuTuSwKSTraVUX7rLQ6Wom/giazpA/b7+kFedGmU5GbLdGnX0lxtx7jTLw
	Sa8tnw/WJm1lqzj+Q2NCXN5fOHdBP/TerxfObdauaVq7xwj8eKKcq2QjG6L5tLqgVxKBqHfdIMP
	CleDXCa9RKyaFrxPLH3TzAIjJnoxEZYXp3JMX09OaO709IIBFHmj0vCp4Yo0E3wLZBr93DDgEi8
	qqA9pew181Hr6o9P8fU8=
X-Received: by 2002:a05:6a00:138b:b0:8f2:3b60:ff6b with SMTP id d2e1a72fcca58-8f2460f9900mr2841746b3a.23.1797759412151;
        Sun, 20 Dec 2026 01:36:52 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm2848878b3a.42.2026.12.20.01.36.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:36:51 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-efi@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] efi/libstub: Mark the hex digit table as nonstring
Date: Sun, 20 Dec 2026 18:32:05 +0900
Message-ID: <20261220093205.29219-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

digits[] is a lookup table of exactly 16 characters that is only ever
indexed, never used as a C string, so it is deliberately not
NUL-terminated. With -Wunterminated-string-initialization enabled
(GCC 15+, Clang 21+), GCC reports:

  drivers/firmware/efi/libstub/vsprintf.c:117:32: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (17 chars into 16 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/376
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/firmware/efi/libstub/vsprintf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/libstub/vsprintf.c b/drivers/firmware/efi/libstub/vsprintf.c
index 7fd6589f4..4528041e4 100644
--- a/drivers/firmware/efi/libstub/vsprintf.c
+++ b/drivers/firmware/efi/libstub/vsprintf.c
@@ -114,7 +114,7 @@ char *put_dec(char *end, unsigned long long n)
 }
 
 /* we are called with base 8, 10 or 16, only, thus don't need "G..."  */
-static const char digits[16] = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
+static const char digits[16] __nonstring = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
 
 static
 char *number(char *end, unsigned long long num, int base, char locase)
-- 
2.55.0

