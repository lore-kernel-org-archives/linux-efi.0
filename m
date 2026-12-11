Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979980;
	b=DMniTy7VDS/Xlq3c8UpT31YT114fq7p6CjIi6vIWWvaSuDI3FdGn1F1ayddp2XSJ6/nw
	 hChShEJBXD4zUECI4XY348p6tEcIbJ+VUgjfzQytE0cnNHoA4Ll2ndYhzrYfdfeBL9Jm0
	 M8aOT0uSALZwSy1Tr+Rjvw5w/8WYcEMXfljEEarVq6lyY5ipjNcu641ffwXE5YrX5jgWr
	 HQW46y/X+WuHussZd9tFtL/+9ABTWeMgLcNE9XhDFLWbP1xR1jGkm+kzr4cJ57IlUII3J
	 /OsHoYRhp/5Z42DxLda8ms1VYjxKVgq7wDaQCPlVQOP+a8WzSVWinma2khz31ps4XEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979980;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L/LeWNeCV+lY19TwKiZWF5ifsRkvMpaoOIe3MVHLzk0=;
	b=aG4fGggQz41AGORmVtc/7pWFZ1USqMVVl7bYYpZ4AHfZ4H4AIJulTqI+YjDau7vJNwpx
	 /3Ym3C55B1dJTMkTU3tgV9Z3Aq0SSoBRs2CAcMZ+sjbDV87Y/P4Xt00YVDVP+Ttgytk3j
	 3iVkaZMR8HeLbuOU5OMqlwl0gCStQf3hkmcvK8Lh+8EfRjG+N2OOm/ZIrt47mri+69/Zq
	 rC1YRMMnvJgEY67zD9NvZWfy+cNOjENrw9m2pYfaxbZrJXsPV9/P/Dz8EGJ2vvgf2rQ7N
	 vFJxdXj/6BCSNKMDdtbXTaardQtYcZS6owWQQOJsoNaxcFjmbG419VnJMu1KEHrTdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UoUI1OOf;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CCA606A686;
	Fri, 11 Dec 2026 09:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CCA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UoUI1OOf
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796979971; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=L/LeWNeCV+lY19TwKiZWF5ifsRkvMpaoOIe3MVHLzk0=;
	b=UoUI1OOfTD7LwNgad0xn4kMIn7WKHwWrerCmsPMgKlenxVDfYQWRQL/TGc3ADwpgfFZI0dhDutFSbNN2IE9wXOty2oXkjTF/WQ+eJhkKqJDJpK1qllBe2xyPnR8pcHFqXEcmxSp8ZDxRvgLOmTot4rCB8SUuRoBhZNTfpr28e/s=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07917192|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.04516-0.00164009-0.9532;FP=12645555962961553663|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLYmfOL_1796979970;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYmfOL_1796979970 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:06:10 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org
Subject: [PATCH] efi: memattr: compare the region sizes without adding the addresses
Date: Fri, 11 Dec 2026 17:06:10 +0800
Message-ID: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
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

entry_is_valid() looks for the EFI memory map region that contains the
start of the entry that is being validated, and then checks that the
region also contains its end:

    if (md_paddr > in_paddr || (in_paddr - md_paddr) >= md_size)
            continue;
    ...
    if (md_paddr + md_size < in_paddr + in_size) {
            pr_warn("Entry covers multiple EFI memory map regions\n");
            return false;
    }

Both ends are computed by adding a size to a start address, and either
addition wraps around at the top of the physical address space, so the
comparison can be wrong in both directions:

 - a region that ends at the top, where md_paddr + md_size becomes 0, is
   smaller than the end of any entry that stays below the top, so an
   entry that the region covers is rejected and the permissions of the
   Memory Attributes Table are not applied to it;

 - an entry that ends at the top, where in_paddr + in_size becomes small,
   is compared with the end of a region that stays below the top, so an
   entry that sticks out of its region is accepted and the permissions of
   the table are applied to pages outside the region the entry matched.

The distance between the two start addresses is known to be smaller than
the size of the region at this point, so compare what is left of the
region with the size of the entry instead; neither value can wrap.

This changes the comparison only.  It is not claimed that firmware
produces either layout, nor that a wrong verdict has any consequence
beyond the permissions of the affected pages.

Fixes: 10f0d2f57705 ("efi: Implement generic support for the Memory Attributes table")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

---
 drivers/firmware/efi/memattr.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied; the memattr table walk requires a firmware-provided
EFI memory attributes table and was not exercised at runtime.
diff --git a/drivers/firmware/efi/memattr.c b/drivers/firmware/efi/memattr.c
index 5edbffd..6628a80 100644
--- a/drivers/firmware/efi/memattr.c
+++ b/drivers/firmware/efi/memattr.c
@@ -131,9 +131,12 @@ static bool entry_is_valid(const efi_memory_desc_t *in, efi_memory_desc_t *out)
 
 		/*
 		 * This entry covers the start of @in, check whether
-		 * it covers the end as well.
+		 * it covers the end as well.  The distance from the start of
+		 * the region to the start of @in is smaller than its size, so
+		 * compare what is left of the region with the size of @in
+		 * instead of adding both to their start addresses.
 		 */
-		if (md_paddr + md_size < in_paddr + in_size) {
+		if (in_size > md_size - (in_paddr - md_paddr)) {
 			pr_warn("Entry covers multiple EFI memory map regions\n");
 			return false;
 		}
-- 
2.43.0

