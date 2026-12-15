Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.94.96.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322488;
	b=wuUAwsZFXpjtot/0gsoJodrzFmmjiIXRSRx+wT9vL83LVK+oH7DnDM3bn4vH1RS0KFqR
	 73smBqPH24njOPw3nGhIAHGvlelurazluN7lvXMxr/Y1gFVEBSUvh4nUY7pd915kY0szP
	 b0wbI05bHngGBFQbt6eQgt/skzP/nPnJZAkPOiOP5kBjpNZbBCMFkiSW6ufCPSl+vB8p6
	 sROkgjySZtvidcD0TC3yQoW0njArXp1euwLmdI66CMp6Xwy4Xz39K3n/T9J6G+FFHYeC/
	 QiIWYViIv1124GeYIjWtnVFsH9mmFExKTf08VFSO6w5JfFsaLZ1eafbhkEzBn7YXvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hHZywf3rK/eQyMccVO36e3dqLLX6YF9xBBdBB0qd2fw=;
	b=ucSRHX3P1Zy/ZDRMxhF10Kxv+benLNPP0T1VNmbsv0rFS7yGH4l9PFC080v95xFFN1sN
	 e1DzfR0xrT20zdiMpfwbF9PSnBxCZbo3JE4cqvSTxCdeV0EwISGeHZDBVPSBqMw8ypPy2
	 xBxrJXVXDNJb8YuPnGRJgbzT+qDefjcKGWNkehKgcDUf8KllCp51v2W6LJtFh4Ckftkt0
	 Bs0Kl/WYZ7HF0C1HPJahZifOV6Cxguzbi3NdOXXonyLQZUi+aradjTu9//w8wVAnVgKuT
	 MHleoV88PfX2XO9Kv0Y1giR9e+F3+1n5hwMb8cAVfJgQ9SZ90O7Hm9VsXl6ClXGI/jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smayr.name;
	spf=pass smtp.mailfrom=smayr.name;
	dkim=pass header.d=smayr.name header.i=@smayr.name header.a=rsa-sha256 header.s=gm0 header.b="vh5hFM/Z";
	arc=none smtp.remote-ip=141.94.96.42
Received: from o1.gomailify.com (o1.gomailify.com [141.94.96.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CDC606A33E
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 08:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CDC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smayr.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smayr.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smayr.name header.i=@smayr.name header.a=rsa-sha256 header.s=gm0 header.b=vh5hFM/Z
X-Envelope-To: linux-efi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hHZywf3rK/eQyMccVO36e3dqLLX6YF9xBBdBB0qd2fw=;
 c=simple/simple; d=smayr.name;
 h=from:to:subject:date:message-id:mime-version:content-type; s=gm0;
 t=1797322480; v=1; x=1797927280;
 b=vh5hFM/ZsvhdaFIvplznyH1f1zzeFK8wRVlezFZWZ95LBGOKjxL8sIMrN3Oz0ANqWeGGZ25s
 fpyEhgCdAw2kqLlnqfZCoWH92jbDDxErzdXFPvplKdSJznFAXvhV7LjmCIgY82Mbr8S2o9zeMo6
 XTMOXLJfpVOQpq6jUD7L2eynNL0neouv0euG/n+9TGlFR6oCjHIDeavlPfe18NlbFZ6EF27Z6Bz
 WZq1vHLPljdXJm6/YTOGBVXS4N1+wVvHSqgJ/DPdlaxTp+pvJAsvYQy7xfKaJdgAWGru+wxfPwv
 hsFYOAN4DQwDyvkEmQt4iMOXK7wtp3EKXnsbg3bzp6/oQ==
Received: from localhost.localdomain (81.217.57.14)
	by mx.gomailify.com with ESMTPS id f879ef8fc4345b6d;
	Tue, 15 Dec 2026 08:14:37 +0000
From: Sebastian Mayr <me@smayr.name>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	x86@kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/efistub: Avoid placing the kernel in MTRR-uncached RAM
Date: Tue, 15 Dec 2026 03:04:29 -0500
Message-Id: <20261215080429.69849-1-me@smayr.name>
X-Mailer: git-send-email 2.39.3 (Apple Git-145)
In-Reply-To: <20261128231650.20941-1-me@smayr.name>
References: <20261128231650.20941-1-me@smayr.name>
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

Hi Ard,

Gentle ping before the holidays in case this got missed. Anything I can
do to make this easier to review?

Thanks,
Sebastian
