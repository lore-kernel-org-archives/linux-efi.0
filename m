Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496486;
	b=xQ/0L/4XJJq7vJKdZyFrWFl2GlqAS/gB9gCfZJ+4bdiJpfXldlAky6gQA0NfOzk4XOrW
	 UUpZS3q3y9cNHeDuSYEhs3indBuZJMyzCIMxm0wvGRb9PquFppdVrltd/ZYkrorJqQNjV
	 eQ3Rtx/sea7+BhwIba9Xk16YEVb0btovbyyo0xlWX0LO3VIzecSXh6a+Ia5/SaP74sL4A
	 AXeKEnGm9gIJYL19TjHKUztcREy6JW8kcQUWF321y+bI/agg7d/38dfwI49nFRO3hhy9S
	 dCpES4hH3+XSI6/fsF4sn2wOZhMyuRnlV6TLefkIQ/kZBDiYmAiKVOE4FOFFgx5B/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
	b=gtDRkWa5azF40VM6aP9YgTNy1pfA3UU/qlTAslPYAldzjcja0hRrugNlltVLu08E7gPy
	 AkTuVJPsMczBKDX2S9wkCpMsED1C8F5DMW/cx12DNMH27DCituy2rNH5dfZYfDcYQiv+f
	 120Kc5/pAfzazaA2yOv4aeMoiv2o3jXZXfJCMfLv2vmkQn71hA9eMYMRoWBMPNDd3NzdZ
	 Rhtk2r9CrGtUeir82xdzh8m1AgLwdaUbu45bwJP7VzX0JIVyqG3xPN9zGGi1gZIZ8UUb7
	 5i3fOVkYrUWntUlkYmwYyBkAByHYWZciSyRX5VMUJhg9LaHargFujNRdYdxQtl/G+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdyKxhDs;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCB8606A337
	for <linux-efi@vger.kernel.org>; Sat,  5 Dec 2026 18:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCB8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdyKxhDs
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5df1f13so2228378c88.0
        for <linux-efi@vger.kernel.org>; Sat, 05 Dec 2026 10:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796496485; x=1797101285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
        b=FdyKxhDseGwhZx/bgVQlqQhWNPlDb2vy57lJQ/mi3mYrurW7ne/SNGAUwS/1T8s4uW
         gMXHYvTTkPREzaKE+glQ00HuQTWewrCLN3iJ5SnNjiCqjl5QW0EoouHYOFLpPNcGQRMo
         rpbjmjyUhldTMnuKy2FQfUE9xND8M0rWlWcJalYsjWXhkTQC6fw0lQpu9eVJZR7ZEiSC
         2sQKNleEMKPMLOkKcYYhKFl8riqBM+4DqaDD3GtMjgkEp4SwzmcarXGu8l3qlS6bX2tW
         XgUdyyqg+032tj10eg/kTFM0BVEBv7ZnNWEhgVQKZi1AR6I5Mute0+//5lKidDBHwILy
         0mOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496485; x=1797101285;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
        b=uo+5/+babpmdw9VeqtcSWXpnCZDbeuY8nL/Dzakfc+YLbTom23M61qvOh3uCUNPelp
         orjKbdQ3FXgP4DUqvVYTQkwlEgTohSt/iUDeXnoo+tMnlHv0oUkIthEHrGHRVvHHYf9z
         PliDwcKOPUEBxjbrwrWR2KsILcQjCnOB6bx0+oTSWJHKNNqQomBwgLiaYxW9K0pRn2Ns
         NMlU8baYebRzljBY08EFwoMFFXZahrZZ6cEYtn7tqByG0DHwZXPr3/jxEV2vYfMn5s8F
         72qyUYvtkD3WEh+RDyG0oP9mkysisCItAGe9lapzt8yL2DQfYJaqQWPPOCn4Wttq2Kd7
         XX9A==
X-Gm-Message-State: APuU4Z8reDqZZs0CDHpybbF+RgxGA5VRr01ngeYJmjW75Kz+//H8gIRC
	YbSqSZDNxIOHYmA86wMHZyrOUvhPOFmKsWFyw1r2fYuwEYADtlwcFraZQY2zmHSXemQ=
X-Gm-Gg: AZFdTZdQRk4M6e/re+4OtoBEnS6BcHRZOphMU69Q8g20BPslaM1JyR97hvS7Og+9rHo
	wXE66gcE+Wn9oqmym6LrwvJduukhdEw1dRO5Iqm7ekjqzLxe/FC89/vpuC8kupEE7prSuiJdvOh
	U7y13s3NRs0X9HWI2k6Ev4KK6Mc69xKjJI1dw9IhQtQ02T94gNk7D+eTmqnpVMxUKUIIrmk0W+/
	Syif4Qw8MD79/72bZwxfCYTeh8NR8x+gouT2bqr4v5UXSNAeNPgHgA0slRM0btZl04z3JjKfVjh
	bZcHoNWiXPggxUVGnXbRPmdXw63O0QC/QlruLS10luoNGlrXWidvYuN+1d3ogPTuk2zwvnmJqbL
	dEm2nuXNpeioM7XnMYwnBd3LyTLdJZDlbFJw9JsYsMNnJOPHnVv6/V306WeaOYDyXcBIdUcDl5z
	sxDt9ROt8Qok2AlCIrzfvmAnJERKfQKzyLHa5IkvbF8CdqWqYuqLrGme9KnLZiarQZFCJZtz0LG
	gE01KcXWb8MB+aSO/i/UCtT1YoCBsKl36vnLoRFxMRkH1OegLNm9Ai5FuZWQGkGMRFZA3L+kXmS
	DkVOYdWvcx2xo/CTiijMkYunKjBsAAf06a+zYfEvl4OP7bD6YfwE1A==
X-Received: by 2002:a05:701b:270f:b0:1b5:c1f1:ddd5 with SMTP id a92af1059eb24-1b5d7105806mr5233396c88.12.1796496484405;
        Sat, 05 Dec 2026 10:48:04 -0800 (PST)
Received: from DESKTOP-7QP7L26 ([45.190.211.215])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm19300132c88.14.2026.12.05.10.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:48:04 -0800 (PST)
From: dev12124 <joaoanandalima@gmail.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Jo=C3=A3o=20Guilherme=20da=20Silva=20Freitas=20Lima?= <joaoanandalima@gmail.com>
Subject: [PATCH] efi: fix memory leak in efi_mem_reserve_iomem()
Date: Sat,  5 Dec 2026 15:47:40 -0300
Message-ID: <20261205184743.1195-1-joaoanandalima@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: João Guilherme da Silva Freitas Lima <joaoanandalima@gmail.com>

Hi efi subsystem,

I reading the code of efi.c and, is noted a small memory leak:

In this line:

	ret = parent ? request_resource(parent, res) : 0;

If ret == 0, is success. But, if not is 0 (ret != 0) ?	This patch added a verification 
to this case, removing res for evits a memory leak and return the ret.


Signed-off-by: João Guilherme da Silva Freitas Lima <joaoanandalima@gmail.com>

---
 drivers/firmware/efi/efi.c | 5 +++++
 1 file changed, 5 insertions(+), 0 deletion(-)

Thanks to read this patch!

Cheers, 
	João.

diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index 355d4cb04..01dcc0bec 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -1101,7 +1101,7 @@ static int efi_mem_reserve_iomem(phys_addr_t addr, u64 size)
 	int ret;
 
 	res = kzalloc_obj(struct resource, GFP_ATOMIC);
	if (!res) 
 		return -ENOMEM;
 
 	res->name	= "reserved";
@@ -1113,6 +1113,11 @@ static int efi_mem_reserve_iomem(phys_addr_t addr, u64 size)
 	parent = request_resource_conflict(&iomem_resource, res);
 	ret = parent ? request_resource(parent, res) : 0;
 
+	if (ret) {
+		kfree(res);
+		return ret;
+	}
+
 	/*
 	 * Given that efi_mem_reserve_iomem() can be called at any
 	 * time, only call memblock_reserve() if the architecture
-- 
