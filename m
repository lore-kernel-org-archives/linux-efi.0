Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115091;
	b=NTl1PeDv2n4JNiAbFKKMYUAWJYIM/2q/1A4PtNjaHwRsg/iwfUXeZeda0liEy0XcwvVq
	 xX6keTbXPPRzh1HKn0cVyAvFbyNnkXwpb9iozC5XNUUu33jCoCIie0Ocg8KjjE+B88KwM
	 kqWA4QJOan8oKHlrUU4gzXcJMAW1Qgcag/gYRsjssmWMHsWphzFuA0sfsV5XJq6Tb5rf1
	 yF7iTjVwdjYcfxjtHPOPutz1u/PtwtdpsctdvoqOIx+UeTKRVp1g/Tph5iLoHbk8V6oye
	 IP3g/TFwcDgWgbwyPdiyWLKHSkmrACHtJPlJCCiTCeKWqAG1bVzCkbpfueDD5zhJcSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O3I+QHBxQ7i4/ubxvR08p4rVaTBxP7oAePatMpwW6OQ=;
	b=RWkMXc48RR5iY2t/3GXgfONHC64mQ7AH6BdtCyWArmxmSyqcCb6i97c99Njhail3alWu
	 cG3iSHNeBb4zgFs0Jd5Bmpb1HsImIqotpQEYk5w3NTHDL1ucDmZjuVFFL+lup8phbUFeu
	 DePHP4AluiaQm6iOZP3AtLnKTuhfDaJmoV3hEC0sswhvWDgXpxr31wSj69HyUNBnFzSRB
	 etHpgPrijOACywlaU4rFI0LGSok9DZZqFPeDHXaBIYqZFYYI9khvGVUnG101Yllo1H+C+
	 gy/PqgriTelOu18Y3LO7DWYYCEeg+yvikif7brIhWem0/5U0uTUt4t9sn3H8LrmvC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8wM56xW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B3788606A31F;
	Thu, 24 Dec 2026 12:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8wM56xW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C66361F000D9;
	Thu, 24 Dec 2026 12:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115091;
	bh=O3I+QHBxQ7i4/ubxvR08p4rVaTBxP7oAePatMpwW6OQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B8wM56xWxK8x2b0lYKownJpiznVGo4GQ+GbiJ6kF1Ay2sifFseIXipdP8JZYaE5iZ
	 zHSwMwlD2gha4zVhAaPxTaEY0AoetX6fGk/GbFhI0HkZlIIXZEhW1W20LU3f3i2Jto
	 WWmFj8mZDZvxcxZeA1J9vktMcBjYswqmqYIAzYOdmVt93XjH08TqDlDheJwE5IYbE9
	 CAUZfSFtZUsjGRAVKG0++Y/B5uqBczsuaHKGqZA7BQ0E0LtB3x43biGscAYD5YtUYY
	 Hs3MDkofvwR7WcsY23R51gafFHcNS7jZozCycfPRRCnxvaYszlW6ERqyheksZQf+H/
	 o66aQv1IheEwA==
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
Date: Thu, 24 Dec 2026 14:24:26 +0200
Message-ID: <20261224122434.2024757-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122434.2024757-1-jarkko@kernel.org>
References: <20261224122434.2024757-1-jarkko@kernel.org>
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

