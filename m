Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963873;
	b=cDzb4w16gBmXpxUohR9TNnlRwF4OEVDlHQbJbAUKG/sm0ExFIB7YtzOewWGGJwquec5d
	 K3Z0DwQC8jz0PZ0rHGPg5skmEVMM4cpyUonYR2MPKj3OqXUtHGY53WG5M0tyQY6N0lglH
	 ttHH1j7lVHG1Mcvn2Gs+7Dl6YgzKAh4r89I4C/XBgx/GZ/jdLYOgevPc0mR4eJ8Vj4oFO
	 SEw+8q37CF4FAPcQ/xMHtqZdqlybCuYh+MoBSo2cR1z+H2Z4T7WkdY9UZctDgBYNdyHl4
	 lb5lh7b7mwsgjICJ+LnXdY5YUgEqVdHLD2O0n6v5dEZ3OtVozWQV6wCvLrKcskK92hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
	b=SiR1UTkkHMQuaW4WL2zc5H4Iw2UO4madmD0TMma08YvOJ0u9TIMtF8yp3CYQYW3gjvI/
	 gRpJlG2m3anJUr/PFjVF1tsh0S5mhQvK/AfJx/CHp/wAzKqATeEXnUuiCfqnx0K6xv2h6
	 nDCfmLGRDu2AFUa1akZYKkgsmAVXdiu90ablJVHybKJW/wep6O3E1o0EQwdqHSBJtc/4C
	 Ev/b7WTgcN6S6N/JqCt5vgpLbJVOY92QtOZpp1wLqHszFG/288EsiHlb7AqoUAFJwSNHd
	 DwA1jEQac2I6mkZztmb2xxYlex+k8+iwZd+3QHytLYnTpKfuP5LMgwEmFUCMwUnuBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AqOx7+QZ;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A170606A333
	for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A170606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AqOx7+QZ
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86658ca4dadso509713a34.2
        for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963872; x=1798568672; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
        b=AqOx7+QZxzx2w3TntuJWBWF7pCCwXdnvIsKs5OIbwH0JMov9QmfkUatx22/m56PRsy
         vDqljlSNfcBn9g4RlAwBaM8XLWhPnRFxJW/6hTOGJ1nkjsY8H0aMINlqpc0cPVk+pY47
         0kLdScvP+Zy8FYJnjt6+hngmqiLK7yv5DwkqwSHfk3obX+Xlgdr2OKqMZbX3cT6Q7Fyq
         aUlrlfjzHgbjHSQPm9htkoVg9SFHZmwDNVYt80+x/HoEsap0zysEody4QowqiR4lBjAQ
         +UmP13AdhhFoWVB0cINg4XQGBYXvvDJ0LzyUne9Ji7V4iRG7dEmaj8ZWeWm33f89nk+z
         qFng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963872; x=1798568672;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
        b=GpHmsd7tzXIYhONL6Z8Ks/4cmWoJjK+IgYmcOqXow0Oz8Fk35VdTRiODtMyqOTfnM6
         h+KUr5FN795FeuuWC6nmhtKbWrDYpDl+6B2a3KWsYpE+xU2o8Hgu7REzsWEQl21ltD5M
         pcI2o1Zf6PewZuh6Ggv8WuCfOCOhGL7kiPZ+bSaFcT2mK/5dOnWv41iFgCTs7qxY/ABx
         psnerQ+Nk1XdW6JX/1B67RlvVBFCzy7Qf9/XmRtCcGWGJielpMLbILfB+murnCFE8ifU
         /5zfoP85Re0TUxIIa8XO/ZAkNNPcHNQko8QNSP/f5a13u5UZNyNVjpxaWWmV/gTZ/fPC
         hj4w==
X-Forwarded-Encrypted: i=1; AL+hErHcEfz3A+Px3pqmvnGFENyeKh9wtMFiT+FKZ2Uo9KFrLTVbLS0dHroS9zao+iPC674HM9Vu0Mlcak0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAMdj1ucZcDxBGIqTvoTZ8njNeW+jnw0Lc0iGwRHGM8Bw9ItxL
	X/UFYc2E7END6+tJELIkpIBofzfzDgFnp1DF7YckSrL/6ITKFGDBpKWFIitxu1Nj4V+RFR5uHpa
	VPEAO/FaS8sBW7FjJ5gOScnhHYHid+wgErA==
X-Received: from ilb13-n1.prod.google.com ([2002:a05:6e02:530d:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:308f:b0:4f9:6348:cd3b with SMTP id 5614622812f47-5899e4ba0a6mr2677637b6e.41.1797963872047;
 Tue, 22 Dec 2026 10:24:32 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:30 +0000
In-Reply-To: <20261222023748.299461-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214082235.52793-1-zhugl3@xiaopeng.com> <20261222023748.299461-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182430.235525-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3] efi/cper: bound the CXL protocol error dump by the
 section length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, guozh23@xiaopeng.com
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Tue, 22 Dec 2026 10:37:48 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
> protocol error section, taking both sizes from the section itself:

Thanks for updating v3 to cover the err_len bound, direct dvsec_len
check, and memcpy() into cxl_ras. Everything looks solid now.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
