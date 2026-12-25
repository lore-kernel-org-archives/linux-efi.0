Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196841;
	b=dgqGFStQG+LmhxbIl+pFHG1eRzo6b07DkO5OKzq8N3e66Mu3ViBkMMkDqo6NI6e08rDC
	 z46/PiuZmfgWZcpJeHzCFIkM90mwCuXGX/RseVvzpu4AJLRnPFwkxEyw3REcamRc5OjDG
	 3Ibiv3uaTcNwvQ6gcPtGiaJTouS4N0Ar4A0gXDG9i14FHPQ3KVAaQjzeZ5NQWnYZF9Lo/
	 pxBXQWIpJLjp/MAHRSkPkZ+VKnn00hKTgngEyov/XaTwJ/DIPG6d8fRRbbE/SCqhnthQ7
	 RrYn8Rb3eVQ3ENI1oUQRVP2ea9XpfEAFu/dK9KUKJ6+MO/49CA2B1EpPZY6xDQTz5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196841;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PdpO1zq4+zGxeEBPKYK57JtNtu9URvgJe3kVsiLUcPo=;
	b=gkZ/dmGIYoslAxpHeOrGoH0wbZ9+fdk4XfD9F79JPgcJvQwXQykNW3hu9/1ee/puqQMR
	 J/x+GdqmgIwhfNQMpsA797LeWMN5+jGs7Ue4+8YEJxH6wh7kg2obkXT+DEc9JkcdiQO7l
	 DiS13CE9FJMyluE3NPxPb27ElqmLwT+9g+PMc6nvgJwsbY3I/VFPXuWcVryjyqUSKQveU
	 mHyfGq/7Uwdoy85fRr/W38gqwa+gGVbQiSV2XHECCLBlViilX3RZzyvuEpXbSetFQJ0gH
	 SUrXmBBr+3LG7oPXVogNjAgRrIlQ1i5ApzwlgWX0uV/Z+mcm9mAQ8fkmZGkoQT14p7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cAjmxH1F;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39347606A334
	for <linux-efi@vger.kernel.org>; Fri, 25 Dec 2026 11:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39347606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cAjmxH1F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pd
	pO1zq4+zGxeEBPKYK57JtNtu9URvgJe3kVsiLUcPo=; b=cAjmxH1FscI9ey9Q82
	4k6CO5ExeMauSjb2KJo6qu5Fn/ssFm10/6+hM+85AZjHIIk/wpP3/tIYND+3Atfc
	agMTCO6KltvQrxUamXWX5dgCIorffhxeicYTr86x5iP+xwa7KC/77XaYau5ffm3p
	tpb7VNVvQZhEZyS37T4DCriW0=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3P0xOTi5rEwh7SQ--.12118S2;
	Fri, 25 Dec 2026 19:06:54 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ardb@kernel.org
Cc: ilias.apalodimas@linaro.org,
	linux-efi@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] efi/apple-properties: bound property counts and lengths
Date: Fri, 25 Dec 2026 11:06:53 +0000
Message-Id: <20261225110653.158500-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3P0xOTi5rEwh7SQ--.12118S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GryUurykCr1DWF1rWw1xZrb_yoW7Cry7pa
	y5WFW5JrZ8Kr1xt34xAF1rCa13Kwn7Ka47ta42k3WS939rXry8KFW8Ka4j9FyUCr1ku34x
	W34DWF1rZFs7WF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGg43UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0A8NG2suTk+5mAAA3s

Apple EFI device records contain a firmware-provided u32 property count.
Adding one to UINT_MAX wraps before allocation, after which unmarshalling
still iterates the original count and writes through the zero-sized entry
array. Record and setup_data length additions can also wrap on 32-bit x86.

Bound the property count by the remaining bytes before allocating entries.
Use checked additions for record and setup_data sizes and subtraction-safe
checks for key/value lengths so malformed setup data is rejected first.

Fixes: 58c5475aba67 ("x86/efi: Retrieve and assign Apple device properties")

---
Tested: ASan/UBSan reproduces the baseline heap write after UINT32_MAX makes prop_count + 1 wrap. Patched malformed and valid property cases pass; an explicit u32-width model confirms setup_data and record additions are rejected on overflow.
Reproduction material: https://gist.github.com/shaos26/e6e3bbe9a7bc06f703b97c0ee917ff9f

drivers/firmware/efi/apple-properties.c | 47 ++++++++++++++++++++++++---------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/firmware/efi/apple-properties.c b/drivers/firmware/efi/apple-properties.c
index f401a04edf4c..aa9729632bf5 100644
--- a/drivers/firmware/efi/apple-properties.c
+++ b/drivers/firmware/efi/apple-properties.c
@@ -13,6 +13,7 @@
 #include <linux/memblock.h>
 #include <linux/efi.h>
 #include <linux/io.h>
+#include <linux/overflow.h>
 #include <linux/platform_data/x86/apple.h>
 #include <linux/property.h>
 #include <linux/slab.h>
@@ -53,17 +54,18 @@ static void __init unmarshal_key_value_pairs(struct dev_header *dev_header,
 	int i;
 
 	for (i = 0; i < dev_header->prop_count; i++) {
-		int remaining = dev_header->len - (ptr - (void *)dev_header);
+		size_t remaining = dev_header->len - (ptr - (void *)dev_header);
+		size_t key_alloc_len;
 		u32 key_len, val_len, entry_len;
 		const u8 *entry_data;
 		char *key;
 
-		if (sizeof(key_len) > remaining)
+		if (remaining < sizeof(key_len))
 			break;
 
 		key_len = *(typeof(key_len) *)ptr;
-		if (key_len + sizeof(val_len) > remaining ||
-		    key_len < sizeof(key_len) + sizeof(efi_char16_t) ||
+		if (key_len < sizeof(key_len) + sizeof(efi_char16_t) ||
+		    key_len > remaining - sizeof(val_len) ||
 		    *(efi_char16_t *)(ptr + sizeof(key_len)) == 0) {
 			dev_err(dev, "invalid property name len at %#zx\n",
 				ptr - (void *)dev_header);
@@ -71,15 +73,19 @@ static void __init unmarshal_key_value_pairs(struct dev_header *dev_header,
 		}
 
 		val_len = *(typeof(val_len) *)(ptr + key_len);
-		if (key_len + val_len > remaining ||
-		    val_len < sizeof(val_len)) {
+		if (val_len < sizeof(val_len) || val_len > remaining - key_len) {
 			dev_err(dev, "invalid property val len at %#zx\n",
 				ptr - (void *)dev_header + key_len);
 			break;
 		}
 
 		/* 4 bytes to accommodate UTF-8 code points + null byte */
-		key = kzalloc((key_len - sizeof(key_len)) * 4 + 1, GFP_KERNEL);
+		if (check_mul_overflow((size_t)(key_len - sizeof(key_len)),
+				       (size_t)4, &key_alloc_len) ||
+		    check_add_overflow(key_alloc_len, (size_t)1, &key_alloc_len))
+			break;
+
+		key = kzalloc(key_alloc_len, GFP_KERNEL);
 		if (!key) {
 			dev_err(dev, "cannot allocate property name\n");
 			break;
@@ -119,15 +125,17 @@ static int __init unmarshal_devices(struct properties_header *properties)
 {
 	size_t offset = offsetof(struct properties_header, dev_header[0]);
 
-	while (offset + sizeof(struct dev_header) < properties->len) {
+	while (offset <= properties->len &&
+	       properties->len - offset >= sizeof(struct dev_header)) {
 		struct dev_header *dev_header = (void *)properties + offset;
 		struct property_entry *entry = NULL;
 		const struct efi_dev_path *ptr;
 		struct device *dev;
-		size_t len;
+		size_t end, len;
 		int ret, i;
 
-		if (offset + dev_header->len > properties->len ||
+		if (check_add_overflow(offset, (size_t)dev_header->len, &end) ||
+		    end > properties->len ||
 		    dev_header->len <= sizeof(*dev_header)) {
 			pr_err("invalid len in dev_header at %#zx\n", offset);
 			return -EINVAL;
@@ -146,6 +154,14 @@ static int __init unmarshal_devices(struct properties_header *properties)
 			goto skip_device;
 		}
 
+		len = dev_header->len - ((u8 *)ptr - (u8 *)dev_header);
+		if (dev_header->prop_count > len /
+		    (sizeof(u32) + sizeof(efi_char16_t) + sizeof(u32))) {
+			dev_err(dev, "invalid property count %u\n",
+				dev_header->prop_count);
+			goto skip_device;
+		}
+
 		entry = kzalloc_objs(*entry, dev_header->prop_count + 1);
 		if (!entry) {
 			dev_err(dev, "cannot allocate properties\n");
@@ -166,7 +182,7 @@ static int __init unmarshal_devices(struct properties_header *properties)
 skip_device:
 		kfree(entry);
 		put_device(dev);
-		offset += dev_header->len;
+		offset = end;
 	}
 
 	return 0;
@@ -177,6 +193,7 @@ static int __init map_properties(void)
 	struct properties_header *properties;
 	struct setup_data *data;
 	u32 data_len;
+	size_t data_size;
 	u64 pa_data;
 	int ret;
 
@@ -200,7 +217,13 @@ static int __init map_properties(void)
 		data_len = data->len;
 		memunmap(data);
 
-		data = memremap(pa_data, sizeof(*data) + data_len, MEMREMAP_WB);
+		if (check_add_overflow(sizeof(*data), (size_t)data_len,
+				       &data_size)) {
+			pr_err("invalid setup_data length %u\n", data_len);
+			return -EINVAL;
+		}
+
+		data = memremap(pa_data, data_size, MEMREMAP_WB);
 		if (!data) {
 			pr_err("cannot map setup_data payload\n");
 			return -ENOMEM;

