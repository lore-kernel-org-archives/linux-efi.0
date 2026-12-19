Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668561;
	b=KvorbSihasd4Mr5m+8wS9tLoytV5XkBqCdk3yRKXH8A2nRnMqyiVWR60fM8EmkON1Aru
	 FQaXlVyJVZa/mYx8n/DpioWWAx/nCUWFrnlVuz528zalgOP1Iu0WHGIa4wtTdWmQfWZS/
	 fMBP9voFoWS2epZkgpt/eOqKUcz2e3m5+Xf9xRALhrPuJCoTzcQsXlV44enmt6o0ypTJe
	 sdZnf26y8uuQOCA+sBr64xn2/AO4/f8taip15iCmyiAG82O2kM8kKntH5Ylchh3Dgh+86
	 EgT0qDpZD0b1RJcFS45QoVLqY6BnZZuWO2CjJNFo0q0qvxUr6qXGMiT4hLikiZpR1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
	b=kORWfyfLjFX1IYY7cJJbrpzrXMhHjIVENXVeXEepb8Dt+ZT3TOX+OMlqKKcJIQGNzSAD
	 9me4r6kDGhFNERFul4zvQ5BjNZm8hfxk9kzY27zFp3DD3JXTYIDQjalH0wH/6SOVsSFQI
	 erM6MO+DjwMDx5NV7/YGaVI8Zto3BYcRI1mtfwkghsdNHzNN5XUxcq6MG6zfI0x3r06kR
	 WvYcLf+COBkUPaNrraJ82dlJI7dzV2dM1DBdLmp0+FD4JKBaj9BfNhw9rPRBO9SRwtyKM
	 +RPPlyrKh1fVaApSG1ICfveQht44P6BicRzAig05ZyAeGQS4i7PwBdA8cT0QeSccWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54786606A32F
	for <linux-efi@vger.kernel.org>; Sat, 19 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54786606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so871472a91.0
        for <linux-efi@vger.kernel.org>; Sat, 19 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668561; x=1798273361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=fCI0gooNtfKz1mZOIfv0E7tfBXJXNr+4tP0/fEq2NYAtlOx9qQ4u2yR/pT3JwuwAqR
         Dz9sfN9Hgk6CfEExcQBEo4cLEt/CXd+BfO9eDhpEqyZI+RwSuFHGnDXJrMinulHQ/uny
         J281gtsQ1f+ix2VryCyAAsez0i1YHj9JvSOebYC0oVTmVuh1l9x7kuKHC50J+5g5K+qw
         MbNRA46FtByGHBh+czQSHFQ6YnzWm2ru7ZBVEsGAhCOKQvBwT4UtnF8MsUC2m4XYo1eS
         4qn0AUR4QZcSr3J8/ioZ5cX6BdD9odOxR0g5luEsfl0adnpGkZtDmYV8Fs+yUEZRYz3f
         tXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668561; x=1798273361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=NqdpHcSe7Mvfz5e+qWr0z3vefInSXgtu7R7+P4m9Zh1g5FWlTC4OsjKAS2bxr7ftoL
         d8rHgtkqviiTLFGzD/9akSmFYpSZAbVlBV6eawtU2fD1GJmXTaosPKcQBUIFHaJ2HE6T
         iGT5m/OABfp/7AUvW7b46A1kurFFhvcST2DSAGXMLy/qVqIwArr20N59w5yOA+xa+Opv
         Mz4U9p01K3JD3cBg9iXpLXsAy3Rdhd1ePaBkS7NlVwRQkiv/NMtbjIit0WkTHcvD8hRu
         gjRGmEydUj0XfFocsZZ+JjnaESRqXAr6LcCTZuYvt8eI0rfbUYwkN7u249guLRN8FSL7
         xnEQ==
X-Forwarded-Encrypted: i=1; AL+hErGKPD/Oi4lcRuIbkjUyQcgHlqCpRJt4T3TzZSe0W20IWkhcXot+jQziFPlQhyQLEYNrNWCtReOXjyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE2/y72LP46l2oOlC+Laio7mbWObKSY/Bc1jBvTi1lvDdaz6HY
	bmnBlA5Ehmx/8XHpk1LY/jY+1AQKoXMf3BtjhNT7rm2fBr6Qd80DXJZg
X-Gm-Gg: AZFdTZdRo6esFnStRtWoZwa/wlK0crZnzgJaASO1xv2zr8FJXg9A5f06YXTbJDGqGy0
	Sz4cp2vzqwlw0i4cQxGBEvuf2lGWrEQVXVrZ6SNs6o/VmPybsfOg0eHsZF5c9eIADy4zcvaeTpM
	SCXayiDYowp/VL+VAYsg7wcDM19aj45Uw0lz7FB84HUZR6tpjeWaplJlCuVfhHHrd475HyFgQUq
	OjIPET4q0LMnV4u71HQH1JSvlFUtZLvaMP6Gs12oCmqmiJnmHV5T+KAqgfc8S5eaQVYKIxD9tDe
	sUy+zq4SswQizs5ToolocKGI8VVgoZDC9tgtwgxNOg1D59C3cNs7L82gMTWaPlCGzn1NNwCLv9O
	geQ2tHZcSQ7Dh+eVHeotQCOqy4iuMxEjsraZUF0w2f6HbH7ZBVT92msLtkig9GnjSTEzck6hP3F
	7ahqWuvN3t9gDbgCA0shm/Yog6VAG0R2oQRJ15V3Rq4JDEhwg6Bys2exbJstpdPcpVuX9oJ8sHh
	383m+ih4L09IbBWgaHEkS1fumxqeZw/L0IrIxtazcQWKKQdOeNzkp342DRioDn4V9Ui0uVo/tIU
	p9k1Q9a1306VpOPlXu4MEAvnFzUZh2D961C3eA7C79km7+WveFSkryWaSXw=
X-Received: by 2002:a17:90b:440f:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b9b4249f14mr974490a91.47.1797668560695;
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d35136esm954805a12.27.2026.12.19.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
From: l1za0.sec@gmail.com
To: jk@ozlabs.org
Cc: ardb@kernel.org,
	anisse@astier.eu,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] efivarfs: initialize statfs ratelimit flags once
Date: Sat, 19 Dec 2026 16:22:33 +0800
Message-Id: <20261219082233.735061-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Setting ratelimit flags after every rejected request clears the internal
initialization flag and replenishes the budget on the next call. Set the
message flag in the initializer to preserve the active rate window.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
--- a/fs/efivarfs/super.c
+++ b/fs/efivarfs/super.c
@@ -96,12 +96,13 @@
 	storage_space = remaining_space = 0;
 	if (!sfi->mount_opts.nostatfs &&
 	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
-		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
+		static struct ratelimit_state _rs =
+			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
+						   RATELIMIT_MSG_ON_RELEASE);
 		static u64 storage, remaining;
 		static DEFINE_SPINLOCK(lock);
 
 		if (!__ratelimit(&_rs)) {
-			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
 
 			spin_lock(&lock);
 			storage_space = storage;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
