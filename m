Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115114;
	b=1YHrbnP6lJohJhssHPNotsFzktXlBRcEY36octZ8auExhZc3lNJEuNGXS1VGKojk5Qx8
	 PZtA2EUP67/RO0/KihdEwSFT3ktsoSXBjgS4Cao04raAibzvSSB2XPfXvJaehiZ/jg/fi
	 9LCJh9DMmC9s/vBQnc2obEXKzgQ2GbzZYnfszPS3+SRBnEWFExh3aI35D+C/DzLaGF8dI
	 OwpWp1GeGMKjtF8mttDu12phugfQ/qoISr+OVFJdXlqP5hzXIuO79yEQsSouSmUQ8qOj0
	 LVy6vVTozcINMIpV0HfpQQPCfv3wjEK4jGoaLCAnjjfuWF9rIo8eXNq15Fvcuj6ar9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O3I+QHBxQ7i4/ubxvR08p4rVaTBxP7oAePatMpwW6OQ=;
	b=3im5HD9+QGBMjg15SbictJhbPW6m/fmTdVaR7jGp8bGZEqM5MdAaxDjvhvu35t2X+t2W
	 W+QBue797FBxh0UIAF+CKjw2UamKWsQEcfVqKAMORG1h1HUzd7w7SNjqnBNYqGpoFnlvG
	 oQfwMVGShSlkbclbUAWPV1eIf3XTg9MuShSaEeSOIdQUrxTqPiTNaxZpxxoFERt+QQlql
	 FOQMccAQCDBpbw1x7kG/5Upnv7qwYNPL+sWG4fO2D9MVczUJ4SChMAGwckV0GcXyjSkEG
	 DMgeZoZ0xUcmKC/3NtfjvhznB3GPXzZRnvUfKzkFUDNXGN9ysbJVUUshkuVJHr/3DOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUnS+SuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 78894606A31A;
	Thu, 24 Dec 2026 12:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUnS+SuU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7A0591F008B5;
	Thu, 24 Dec 2026 12:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115114;
	bh=O3I+QHBxQ7i4/ubxvR08p4rVaTBxP7oAePatMpwW6OQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bUnS+SuUCReC1Qr6Gsry3IaYgVbZSuHppswrpAwlQ05ZoEOHRBSuV36pvjPcxw3Zc
	 3O+xljHAjuEgsocwi0aTWiIOqueE5NXeX5nC0S0StdAdVhZKmB0LNThqAAg/EsO0n7
	 7WWwCmLzDQ92jgM1S6sp01iphl9zVPbwzjmy9eCImBw4F6KNFSn4O1qYroOivGUGx7
	 0WWxZ1ZkVoZgnMogv17Tejk+8bIyAo8dZUNLjL1BvYAArWmO4FEl9gSqxQmDmIxTbL
	 8dtyrl/tZ2+yOn0lT67nb21Jddu1fKKcxVbGZ4EhwmMy++/S02Z4KQ8W8J006oJz03
	 eXseWcBbBpP6A==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH v4 02/10] tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
Date: Thu, 24 Dec 2026 14:24:52 +0200
Message-ID: <20261224122500.2024904-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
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

A failed copy prevents the /dev/vtpmx end point from retrying the same
request:

1. vtpm_proxy_fops_read() discards the request on -EFAULT.
2. vtpm_proxy_fops_write() rejects the next write() with -EIO.

Fix:

1. STATE_WAIT_RESPONSE_FLAG set if copy_from_user() fails or count is zero.
2. Keep proxy_dev->buffer and proxy_dev->req_len intact if copy_to_user()
   fails.

Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm_vtpm_proxy.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index 106d2384f8cf..66fd723ea529 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -78,7 +78,7 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 {
 	struct proxy_dev *proxy_dev = filp->private_data;
 	size_t len;
-	int sig, rc;
+	int sig;
 
 	sig = wait_event_interruptible(proxy_dev->wq,
 		proxy_dev->req_len != 0 ||
@@ -102,18 +102,17 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp, char __user *buf,
 		return -EIO;
 	}
 
-	rc = copy_to_user(buf, proxy_dev->buffer, len);
+	if (copy_to_user(buf, proxy_dev->buffer, len)) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return -EFAULT;
+	}
+
 	memset(proxy_dev->buffer, 0, len);
 	proxy_dev->req_len = 0;
-
-	if (!rc)
-		set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
+	set_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
 
 	mutex_unlock(&proxy_dev->buf_lock);
 
-	if (rc)
-		return -EFAULT;
-
 	return len;
 }
 
@@ -146,15 +145,18 @@ static ssize_t vtpm_proxy_fops_write(struct file *filp, const char __user *buf,
 		return -EIO;
 	}
 
-	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
-
-	proxy_dev->req_len = 0;
+	if (!count) {
+		mutex_unlock(&proxy_dev->buf_lock);
+		return 0;
+	}
 
 	if (copy_from_user(proxy_dev->buffer, buf, count)) {
 		mutex_unlock(&proxy_dev->buf_lock);
 		return -EFAULT;
 	}
 
+	clear_bit(STATE_WAIT_RESPONSE_FLAG, &proxy_dev->state);
+	proxy_dev->req_len = 0;
 	proxy_dev->resp_len = count;
 
 	mutex_unlock(&proxy_dev->buf_lock);
-- 
2.47.3

