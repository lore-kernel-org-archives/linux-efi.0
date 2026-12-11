Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979981;
	b=u/5DUrWpBDIzTi4x5jE4bAwVUfH9Ff89tG8MxtmfiFwKRzoLilmamCD8eboAZ/t+Hcwv
	 PEBJH7ZNkEuCNgvnyxPoabfwf3Hr6GBUSrtAotna8JHixuz8HvbyDytcA2leB3KUxaXh9
	 zjmnF2A4uAljRfvsnJV7Id/1t2uxenI/QOy718uLNp8iGiCyTiNCahoawPY+/6DIfDzCb
	 Yg6EqZa2hRJprUERol5cg/Z/S20iP3VZWkGGRBL/LgZHje5nVCpYeW/qHnIDVX4hP4PBH
	 cwvbDzzJH4VBo9DiKYTo6Zp31iFdxeH83glZw1zCx+tXj15aRv5v76EMRV/2triSXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979981;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=73vMF3p4ZLFnq1KY+t0AQwy9zg4zWDi4pJyEEMS8/jA=;
	b=d2tidXAelf055Trj8FRlrx5QIsx6+HxiIg/y16OxHwXeILUDxOla/eRXgZ0+0kbv8Qcx
	 DUU5eH15sbwaxX/TDdtt/tfqK162PO0BvU5MoOSJUEQLm/FuFlOoUWBc1hMTUdLTSkiGH
	 7EgxcbRGtWEkfYsBQUIjdhq/WiX+uOjCB7QTDK3DRbWh4dH50lGzMqbCK1PW/NxH8LGgw
	 ohNmn3U24ROMZT2qAQX9asKwZxwnNVWEFY3OVMfFVGdmO3blSIQLA484MBZuWbv9+kq9s
	 aXgNOKRKNvXOrt8a4BCe6Ih/z3PHg2oLGIaUkEQz8DdIMZPDAewhhAsHaNzwB/mpuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XfT4JDcZ;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D12606A687;
	Fri, 11 Dec 2026 09:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D12606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XfT4JDcZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796979972; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=73vMF3p4ZLFnq1KY+t0AQwy9zg4zWDi4pJyEEMS8/jA=;
	b=XfT4JDcZLHfKPs2dRHNOxJ+JKnfJx8f8HkHGWyOKP8OaZLJO2IP33/SgEjSF3SMWlFAbELNikoDPSSIUWGWrUOV7HfWIagoO7MYfJBw5JCSxmgPmThtdgLn256vo31QS0HkBmgI2jO4Vk1nlFlpZTSHsusiMFyYHuNxASWDCXwg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1014825|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00433421-0.000234641-0.995431;FP=7452938609178639599|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLVPrXt_1796979971;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLVPrXt_1796979971 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:06:11 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org
Subject: [PATCH] efi: memmap: refuse a memory map without a descriptor size
Date: Fri, 11 Dec 2026 17:06:11 +0800
Message-ID: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

__efi_memmap_init() takes the size of the memory map and the size of one
of its descriptors from the boot stub, from a DT parameter or from the
setup data on x86, and computes the number of descriptors with them:

    map.phys_map = data->phys_map;
    map.nr_map = data->size / data->desc_size;
    map.map_end = map.map + data->size;

Nothing checks that a descriptor size was provided.  Dividing by a zero
desc_size is undefined behaviour: x86 raises a division error, other
architectures need not trap at all, and no architecture is required to
produce a particular result.  This runs during early boot, before there
is any way to report what happened.

Refuse to map a memory map whose descriptor size is zero, so that the
division is never reached.  Refusing the map is all this change does; it
makes no claim about how the caller continues to boot afterwards.

Fixes: 9479c7cebfb5 ("efi: Refactor efi_memmap_init_early() into arch-neutral code")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

---
 drivers/firmware/efi/memmap.c | 7 +++++++
 1 file changed, 7 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied; populating the early memory map requires firmware
cooperation and was not exercised at runtime.
diff --git a/drivers/firmware/efi/memmap.c b/drivers/firmware/efi/memmap.c
index f1c04d7..92de9a6 100644
--- a/drivers/firmware/efi/memmap.c
+++ b/drivers/firmware/efi/memmap.c
@@ -37,6 +37,13 @@ int __init __efi_memmap_init(struct efi_memory_map_data *data)
 
 	phys_map = data->phys_map;
 
+	/* The number of descriptors is computed from the size of one */
+	if (!data->desc_size) {
+		pr_err("Memory map has no descriptor size! phys_map=%pa, size=0x%lx\n",
+		       &phys_map, data->size);
+		return -EINVAL;
+	}
+
 	if (data->flags & EFI_MEMMAP_LATE)
 		map.map = memremap(phys_map, data->size, MEMREMAP_WB);
 	else
-- 
2.43.0

