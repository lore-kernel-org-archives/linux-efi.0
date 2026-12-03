Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297744;
	b=sTM1XG1MZaDlV7HKKPs1DR2tuNOrCndJqxICBiKPW6M5TE6Ai48GnlCIOMvmFlq5oUlL
	 r05K8zYhhaSQNCu8ewQ3/8P8sBEAdAg3oeM2H9f0S/tukWRS7DPCYgIual71d9hFh83KW
	 JwR2XyNEDlnVixCogTpDOT2cwWNDk2SOaiLxhVGMp7gv8oXdfm9dcITNCbs3M1N1vPHiE
	 9T7iVjlnS3snRFy2KyO0D1Uko07Ci7Lnuv4J6NiUZdaEoVV7DAK//7aTh6WiQTHhfv2/p
	 kP7Pr1fYzBTS6Hd2gE2JsEa7NVPmLXXK36MNGkO7YlLWpOSbYRa8zS14piohFu++maw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297744;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
	b=gcv2K8iM5eA2RRT+X0z2r6eu2r6cJ33k8jrChZbdFPXnc6esbJxg6gl7OCblph4Agw+f
	 Sif8yS/d58+QbzU/ikec2gCnY3mFB+rOmFGuxSVdaX8PvoR/KNcyCSL/0wJ9PicynTjeT
	 cfjnv+NKGTmKua0blzeXyqySYoW3l077rONGK38z0VJpadIWDoE/3tsfjgOm3jxgkqtDb
	 VqO5djW46IeD5DsvULgA20j1eKGcJ4lKKNKDEKisDlvQUif9ivY53N4/8QDLzw6WAWI/5
	 BG+6gVFobxYnEL2PEKMd/DM/WtY4NtnVYpyDyAq+aLUrRhZ07nMMuvSLpwidKhEwW3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qn5SlIdL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A372606A322;
	Thu,  3 Dec 2026 11:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A372606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qn5SlIdL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OrlqSvVjhDIGTXUbqzfZQeNG5MAancHp7FZqh4ncWtVgjYN+hOJoTPxKntmVjREDDtwrLNLSxU+GZmeOX2XrefcvFwKbtiRzt19XRGSrbGR6wHKu+TlE0pDGjeYvmOPU566MHcYik5aNhgUwoBCK/G+0viknHQEfo5gGP0eO0YkN1A/9kxNYXrp1zihWsmooEHIsLsBjAr5fJuavdabRZgV0xnk3WrirNAVYDHpnrfaKkTs7bIE7MWGrMM1bKikbI7JeV7E2QyL9CCsS3mTc0hMd7DLnTOMEee68RGmYy4QJhGRxONBYN2Rfnd5On48M1d+HhgRxu5BSYyWAvZ7ufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
 b=cImLds3REMzB/jff2F9vXljn2/+CuDMKm8c9H3VjUGhYsKLFkVWF6JJfeYrlMbCIOaV9RRfGFQAn6EICFqGEIFkxlr6ZKMEK6AHanaP5YfSdL2jWNa8fels0TulehqeQ9GK3B/zJEmWRYhaJ4PvF5cZNFvDHeU2WVTgO2lydlrbvv8ckeo79oADFNbYIrdSR7+EPZzawysV00TgZyxGRIJbLF+P+3vDx6ls29hjg/3bfJpyLsI1uy682BQAXdzJt6tgaKQZn+QXBb1AgluPx2QqtzEOlO9IiCTSB6ecVnAOEST2CT1Pn2sHlUzkosIH/rpNTiqOWyXsN4xoONXFZYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
 b=Qn5SlIdLZleKcPlL1ErIJx/Vu96F5OQUJSlNuKA1qfyWtfU6XJjqDNlBo3QYwxky0FVNVf5D9WSKWkkypXbZLNZzU3h/1i0SZydRK91vz202XSCh3H1+sxavU2pheh5dwYMA47B3669+0AAAJfF1Uwb4B7YWF7kz33Iliy7/wXw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) by
 SJ2PR12MB9139.namprd12.prod.outlook.com (2603:10b6:a03:564::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 11:35:39 +0000
Received: from DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c]) by DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 11:35:31 +0000
Message-ID: <181a5fab-4dbd-4e8f-9b00-eb9150869744@amd.com>
Date: Thu, 3 Dec 2026 12:35:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/unaccepted_memory: Do not accept ranges that are
 no longer E820 RAM
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, stable@vger.kernel.org
References: <20261203113224.250498-1-pankaj.gupta@amd.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261203113224.250498-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0210.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::11) To DS0PR12MB7771.namprd12.prod.outlook.com
 (2603:10b6:8:138::6)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB7771:EE_|SJ2PR12MB9139:EE_
X-MS-Office365-Filtering-Correlation-Id: 323f6517-643b-429a-cc42-08df5131898c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|10067099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	8s1ljwII08TkdOMKgoqef2aGISBp2RJUkDX4Gdj5B9KXPwdSWKSqIE6MTZJP3KQCX/OeWZbohlRpdMR7x88p+eWYuOIqCkZoG0QAtp9yTOZFBp05dNLKbXh4r73Z33c2cYS17xEhP4K+MGcCvpaxJvcmQEM6ChEwCgyOBpVv4wl98zwkIlWWr+P1tlJIMhtrCnIz2bKqibKxlWm/UFXvoTuh2+ecBgIIm9BT++78Z4We5VtTwyv9yjNiZayiI5tgxdco5onPlEt4o8ibEshmbrD9IVcfzUg+rfJlySNpuiIfJLozaM0YcRliplkRFtA1AbrrJV0hHVvipiVMJZ/GFQqYUNZku09GbQ2C5CWfSrx7wRWvXv3XFR8jBSG9RCUahSOHKwZwj10DYceFZZYreBDebwWx5AFs+prMhjNRl9nvJEBOg22K9y9pASVxvzwAWdlRXX/67nWglEMvE26XF/lz3tk/H2z1ZziVdS/cjWFMoaEFZrifQpZMkIhsPIUgh9Vdy7Z3a3UX1xTUpCkXI2H/TYbM7RpGFbXTVzSi3zPioXXMyf2vFwkpGe3IiW/FIxuDSF8mEegyX4qoxAmgePFjHpdyJv2jHaAvJV0D72tX7YfGAEdbvKuy4+DmXaSCCUQP3RvWUTHCn1PyC3RldKo0KGtALMBCeeartP+PSJ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB7771.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1JJaFpaZHcwbzdNMjBNTHc4eDJZT3lpZ3FtUUJkRHhGNnNDcXhpd0w2OVJq?=
 =?utf-8?B?SmNBTkpxSklHYmRSNEhBUWE1RVJnc0t2ZnltMS8xS0o3RWRHVVBiNEY5d3ZK?=
 =?utf-8?B?N1ZiMjFxVnJQcmtUZytPdGFXRDh3L1BZODZ5S0kvdzdFRzRCdEczdUtDbVMy?=
 =?utf-8?B?bW9RTWJzdW5Zdi9BMjJ1VndOVkNqRDBjdXR4TDhtOGt6OUcrakJpZTJueUZC?=
 =?utf-8?B?blJUdEhIcG13cTlybGJsU1pDb1R5VEFnWUpOR3FRcEg2VHNiaWVXaEJvZ2sz?=
 =?utf-8?B?b25xekh4Vmc5MitKTnNVYkRwVVg3bEczSkRuazFQM3BNT3dWTEJuaTBDWXk1?=
 =?utf-8?B?OUM2U2xKUzhRdWN1TXNGcFFqUmFnY2Y4UmxLRUdEalI0WjFCWnFOYUJjS2lX?=
 =?utf-8?B?dEtxZXRQWk5UbDZGdkNnT1hpb09xMGhqVEtHT0dsY0xabWRTZnpZT3kyVXdM?=
 =?utf-8?B?OGw5Ym5ydDgrTks2ZzZlcGlNMUxGVzIyb28yT0F2WURBSThqYTNjT2N6UXlG?=
 =?utf-8?B?TlZEWHJWaGxyV09LU2FIU3lIQjBrUm80cXI5NVRqcXlHbW9pLzB0ZmRsTFEz?=
 =?utf-8?B?U1hQbU56Yng5Z05VWTRDSk1idEg5MGc4RnJSWjhWeEhZTit2em9qaDdvVkJ0?=
 =?utf-8?B?N2F0T2RLd21TQWZpK3NhZ1UvenRidkRGZGEyb01VZGR2cmROY2hLcXFrQmRZ?=
 =?utf-8?B?T3dhbWMxeSt4NlA3YVVlUzREQ2FWNy9qakUycjdzeUZ1K1hHMXVxc0NIZzZF?=
 =?utf-8?B?aDI3K2RhelB5Rnk0cFBQM0I5ZEN2dFpqNEpVQzRsQW5SSVBJVVl2RjBrRzVQ?=
 =?utf-8?B?RVRjUldHRWhYajRyYmQ5QzlwRURrRWV0K3ZvL2JyMjZMZ3FjREtWSURwT1pq?=
 =?utf-8?B?bEprQytZZHVNSSt5UFRzR2MwaThWK1JjWGFJc05JaU05VmcrdGJQbkdtRGpZ?=
 =?utf-8?B?QXFRR2pQTkcvZkdrUVR3Zm8vQlIzRmUrQXg4NXpUSkowbWZTYWtyT0VZTUI0?=
 =?utf-8?B?dUhnMlBsbUlyOE12Vk8xRmhhMzBrN010ZHB5aStDRm4ySThZSUVJbzlySDFW?=
 =?utf-8?B?WjZ0Kzc5ZGNCQ2g2bUZiaDk5WEhKVG9nRTJsL1E2VWx2Y1lpQXFoNjRrU1Nq?=
 =?utf-8?B?bThHTzdSOU9QQ1lONUFJYklkb0kzMHh2V3dlZ1J6OHdpdDNJa0lXakhoS1FM?=
 =?utf-8?B?MytJNWtjd21DQlF1Ly9HaFVXVElnRThaa2hUc3hJdXFDYnZQRnYzYU1EZUZP?=
 =?utf-8?B?ZUN6QWEzMGhHYTlJbnF1Q3VteXEyeGcrNk5YQlVKVEJiZDVEK1FUQU95eVc0?=
 =?utf-8?B?aHRUblZKNzZCVmtJQlpkNTBVTEl0REwvTjFZYStndWw5LzJKZFNiTlhFaGVj?=
 =?utf-8?B?eEtZZDdCSmlnSXJYVWtQbkdVU3g2b3JLSlVZUXdVSU5IUXZHcDZaNlczaGRV?=
 =?utf-8?B?cFg1WUMwbWxlSkp1ZEdyVHk2d3dIR1J5ZWhrYVFNNURZOU9xSERCaFJWS2tR?=
 =?utf-8?B?NWZYZW51Y0wvUWtTNStKK1h2R1pGQUI4NG5FdmFnQ3ZLVUpJWTdyb293TE5S?=
 =?utf-8?B?aUtCTXRoVWdMS01Yb3FSZXN0MlF4c1VNd0lWTnRqZG85RmhSSkxuVlhZU1dI?=
 =?utf-8?B?Yk5Ic0xtajZ4eDNhNHFWVW9GeTB6eUxTWTRDVUlkS0UxL3Z1cWRCVGx6bFY2?=
 =?utf-8?B?bkFTKzJOaGpsZDZzVWFXRHROT1AweFU1MGtwNDQxMHJnRVZYbDZtczBSd1Fz?=
 =?utf-8?B?YnpFUkZodUZEZlBaNjAvL3Z4QWVsclhNRkNvdzVmaE1iaTJ6UmdGYWZodGhu?=
 =?utf-8?B?TGk5TitDNVZhQzRtWmZVWEc0aGk2eXFnSVFZb1ZYSFpYOFJqT3JCdndBMEx2?=
 =?utf-8?B?S3Awa1Ria0ZCWmhjZzNPcXo4MHNlNGhiYmN0bTlWKzBJVGVyMGsrRGZFTkpT?=
 =?utf-8?B?MWJSdS80enZEd090WFFoWk56K2tnMFVJYjJlLzRNWHZ0OE9KWmpaQzZOaHVX?=
 =?utf-8?B?cSt0clk3R2hQQk5WUDh3NW5vNStWbkJJbUY4RjljRGZIalRjV3M5aDdUeWw5?=
 =?utf-8?B?ZXVIeTRidWgvYWVaUStWSlZuNGlEVFdOUnFwMXhOeFFzT3pPNklJdlo0QkVi?=
 =?utf-8?B?RzN0QVNmMEtpWUZZdVNnazQ5dno5MlAwVWJaazBaUC9oL2N6Q3ZwQnIySlhp?=
 =?utf-8?B?eFFCdThWcHMxTzhoVTkyZnJUME9RSjFZZHV6TlB4NW5Cb0p5VFNTV1kzdVEy?=
 =?utf-8?B?VlloNEJYRVJuOXlWSUplbEdaZDd2QmtrTGtRbVpLSHBleUJUakFLQ3ZPcEMx?=
 =?utf-8?Q?8THQqEKAsfH5j0HSor?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 323f6517-643b-429a-cc42-08df5131898c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB7771.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:35:31.5861
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7HupdPAnSJsasu8djEDU4yxGqcq1fI+1HslGSrcuAIQS1b04uvXTOZnBzH/yUqNYuCEsEt6D0qMvOuzKhLkupw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9139

Please ignore this patch as sent by mistake.

Thanks,

Pankaj

