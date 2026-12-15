Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331177;
	b=dlbc1y/quaXKDA/PSaSxlxez627J0n1hmHEQ3KV4rBRqRiZF9oIQiESKSCkeakp3w4+H
	 H/L+d80jef/JWE1V5+PgmLjioqOqYEHKaoXI4/2CJn6/g3AwsA/34EIHYU5y04JStnYgU
	 0znOVjP85kmf330Sa40bor9ahCXFOMqweMFGAlf+s41G4eidg+GM7IEe3tnfY6i6oIETA
	 jlnXzdhnQ681raL8GgfXMGeGEbO6tEWrERmrxcfMBNc/GYLSYuiwPFMsyAiFHMkdwshJL
	 f1aPCRpZ2v2l8MJ2b6V1uIauwk4ZszoIO1Q+HusBiOZEX87DUmRjQQf6T5C0t0uN41Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
	b=nYaWmmX7SihcPle9GCLI1LO2CKLEpUEn4oh4VCS0qmuqg8bsj575ps44YDolfUnLRtyu
	 zabI3Hh2pHv8TQbdar5/n9O8oh9usdH5+YTN5gm5CNzAFtqoBvCnZTcV8jxR3cDRBfGIC
	 w3kWSE45pavcNIo1799AbH0EO85GFXJ1qlby4ZTEL5P1boXhwPTj5hkadiMjKddmEOCP+
	 /KCPNes6NbSXBWpq3XQtFNAfoT1nwCQb5ghWjdltG2FUnJTht5I2LFd2ANcQnUzM2h0YA
	 KJXpfbbXR8xblbjwY+UPr/sz2zDvnfkGboLZJzk9LGeDditeKh2dUEXRRb7zcYzKJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIvkRKbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUFvKFPo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB600606A324
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB600606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIvkRKbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUFvKFPo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nF291748613
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:39:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=; b=XIvkRKbZQ61FqgVi
	p1gYkQhgBiNpd1R0HuIUuuoZzPh/hNPVw6nzqXEmPgmnNk9rDK/oXwULwTipPshm
	W1kqODiJCSAH0E42gKXg4VFikHMEiqsrvyVoDQyFnEKuBFGPnoiDPHpWudZ4ElwW
	LyEo3+vIdMYTIbBN7dZwCgi3KA2NxymqDZQHrio7KID+UhkJ5N09EDiI/oGTY2Sg
	Pi0Afuts8WhRxPDk7jrtTQbC5JyZkjVw/W1Bbe0M+O5S/eFngzYFV+wpRof56f80
	h2VQ2Odl4FwPizP8Hpyub1HTcENOYW9UEVGx26jR/Dup3lxUu3HYk4mI1OSx4l2D
	1d+umw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma123q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:39:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so717197a91.1
        for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 02:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331175; x=1797935975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
        b=EUFvKFPoElSZO5+CSh/VFuYl5mfVWKWy8KhqsMmnC/cxrZ/dilctAmb+w8C3K4GY79
         6b+ftu+pjhLRlJFv9hYRdyFyU6VpqvrEqSxXcGv3e+3ay74gHueC47FHboWokVl7VnTk
         K86I/3X+wv0UMnxJO+2eh6/axU0XexrDIuWlQry8qhX/8y2c70Zciu8wI737NuRwssnF
         Cd1X7lhByGfjkty1jB3BlqWg9mEw4C7Gqwf9rUhXFo0KN6ZoUoJ2rk4SARm8/oUtStgx
         INDwgPBv3ZRzZZ+iePMUAkSa1oyVH56wm+gLTyXyXhTTz+cdKP3fp42eLm03NfT4m6l9
         zzeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331175; x=1797935975;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5myGJPA+jgaEmI0tmmBoskizVKiNR7rXX49DxdXhkTc=;
        b=2Qd52R1kRzT2Uuv5QxW2k05AHdWIFWUFJMJAVpAfNaw3+BOSnfvCdZtYfkUnEODBr8
         wDju+F9BMNw64NUmEsdwiby67SWs/N41W91Tbe/ux3YnEqiKT2xUafKaVGWCDnodMAM8
         1MRuzNMrJ9Mr2XKUJ+eZsy4/9yv3lL7mvTn1PJAOu0zwxIqix2gjY38l7Wf7lvUKOAPo
         feXIoMAbDYF3pEXa0mDlkNJEDK4CJlNjbh8RafhgbZKucetUJDds+Ls6k2May8o/K3Mu
         7qcELKekSSdLWiOgE1opkBsH1eaNFzd+l/0XuIIh7N0mjYM0t3UCyq3HOkm2Wj4LoJgQ
         kwrg==
X-Gm-Message-State: AB4q+uE0VMvzPSZNvv3aOslkQ1VD2MLkgTfr2cj9JnAarIt+u7PM9ZUy
	FCtrGnCJO+P56AzTd/BEN+z1zfHpLA55N9OHPGlm2i7QdVpSXpSsWHHy3lEMqb9LCJUBr+xvrDh
	vHw9oBDqAv9lrGAsA7vTHLs+87jGLoP9gSMfP7IL9B1Strn/MxxV0biMJD82p1Qk=
X-Gm-Gg: AZFdTZfzE3uA2YKLvF60pdDsn8+HM0ECQD1bGJTSCAFEdSzSMkWyH5n59JhatDlfOAB
	LdnFiIrwGoH6x7vkC5O1axoPQ8hFHdbNB8Skft2oio6z3LvnNCQ1uPN2HKuIyWj99QIUVQ4BOQz
	S5HwkuRxTAjZ8352GOSv/VCMRRtT39KRgzh9TUsRIjefNx2iE6csNFDI6vEM7/lC3l8Mu/uBqoi
	1AP8SEEcB9vgCFqfym5g8+RdBTa2RUviPUokdLi7DIRwqGbpLT8Y9ZXsxZC3de29D65mnJAOuAT
	v3l8omG0noiAovE+JfM0kjLyrmhb6+tNb7IR8MnYEPFwqpZneBjiKxZBMycAqnU6zQmqRkBmlhY
	O7rwRvbXzxKkrC9wEarH6aQfLozw/094Gtn27L0XJH9wbV4Zg6ju18kc6HKassCcku7c5aPh49j
	d3+XvCpYUklw==
X-Received: by 2002:a17:90b:3988:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b93149760bmr1731640a91.25.1797331174859;
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
X-Received: by 2002:a17:90b:3988:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b93149760bmr1731630a91.25.1797331174386;
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm3009138a91.0.2026.12.15.02.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:39:34 -0800 (PST)
Message-ID: <1b818d4a-9542-477a-bfda-3b129b25e4ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:29 +0530
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
To: sashiko-reviews@lists.linux.dev, Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Matt Fleming <matt@codeblueprint.co.uk>,
        Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
 <sashiko-outbox-270365@kernel.org>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <sashiko-outbox-270365@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX0v19So0Pkijh
 EMmyJpPLN0axKr9C/z8hNU3x7AzeEbASSTmSk1WvUZ14xKtJJANNR7GCEAZdk/nmedzDdml5nET
 QuGLZ7wsSrO7h4T3Q4v8Au3BleUPPtQ=
X-Proofpoint-GUID: yu5VsrOPOc3bm2VnQxN6-bgVShFKDY7n
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2118e7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=StPRuVblHE7eNt8ltwwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+wjsZC9Eys/V
 m2BirOH6m6X5AgedB1tsHDB+X6UJPf+Dk+iy8CQy41xJRdbr4JQASV4d1ru4dg41OLG3M3Vge9P
 iu/VXQP+y3RuEcah6isrYw37ebYfOIVhgfYYQIus9IMy4rlIa9rr6Z/KwnVT3Aa4mefAO0fcOhS
 W5hKQyWzYpINsvwPyf0eFRvpBguCTzzTJPwnHKqtqHWcIfl0Wt/ucU/SZ1xBHmL+V0HkknzrYd+
 0ASkvK3UaRW39pcICI5uxsCZi3IjxN57m9RHfIB5nY2c0kw1FcdvDCOOdZrdMBGp6NtyrFbj7wt
 ESf0lYSr5KUDy2ios1e4eRC5R88J4ohypO/IvGhgFRqNWQbYc+QbbabdkaMqQ5V5RgTieSPdRyv
 z02JwJ89QvJyMAuiREgVusDb+Arq+eeEyYkZEVSY/BKD8u8MYj18Vr7uRtomodIu2w6HC+2MOrR
 8+1WlINP4zJbZ7BwNWA==
X-Proofpoint-ORIG-GUID: yu5VsrOPOc3bm2VnQxN6-bgVShFKDY7n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042



On 15-12-2026 03:42 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] efi: efivars_unregister() tests void return value of down() in
>   if condition
> --
> 
> commit 315829066ce6299f8068eec5b0cc6ae249364bb8
> Author: Harshal Dev <harshal.dev@oss.qualcomm.com>
> 
> efi: efivars: Use uninterruptible down() in efivars_unregister()
> 
> This commit replaces down_interruptible() with down() in efivars_unregister()
> so that driver removal waits uninterruptibly for efivars_lock.
> 
>> diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
>> index f9c28fbdb26df..5771a09b060e4 100644
>> --- a/drivers/firmware/efi/vars.c
>> +++ b/drivers/firmware/efi/vars.c
>> @@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
>>  {
>>  	int rv;
>>  
>> -	if (down_interruptible(&efivars_lock))
>> +	if (down(&efivars_lock))
>>  		return -EINTR;
> 
> [Severity: High]
> Does this compile?  down() returns void, so testing it in an if condition
> breaks the build, and the return -EINTR branch is no longer reachable.
>

Silly mistake on my part, I will send a v2 to resolve this once I get an
opinion on this fix.

Regards,
Harshal
 

