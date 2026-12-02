Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229111;
	b=SDLI27K0GAnitc0cJK1I/BHQUYFV5jnThMTfD+KWSKKM6+v109GdWF/tOu5ZWsgdqiyK
	 s2rLQVfNDQTRE/YjVAM7fY8iNoK98rZxYKTB9+TaXhLLketCcgsiQMIr4BWRB0xwoalsh
	 xe/jCRHeqnkWIdIZ2l8cUoZD1qrEfQdo7RZzjz0PtJ4uU7ynqMPZH5Q5JcuEZz5MsRLAu
	 lF+STgFgTxxzLlFOgbLfk3W6xXhVvw5kPtF/HF7eUBo7CcJ1QsyuTGRFh5SNrGf0OBtJE
	 31pfCBYbv6WXLUvNnXN5R55byLr+GWEwijUDWq9GRzhSfg9lbDVXILvahBdzLg5Mh8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229111;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LDr5KfOyzl+tTcnwVKQLKZsE68yIVzVOGyM8lt0xLd4=;
	b=4+gNx5/WIGDBdxc8iWB77e5+c0At581NquARR8qvQstGv4d66ydT1Ltl+7Y1ZIRmr7na
	 S6GyBX/un35G9kzOu0/PdcCdplZ2b0lqEd0ixD422X8s46RgTXLE9GhB2T3/oL9/9b2Kr
	 O6l70MCn75fdPzYP3oq+Iq02h4QJbk/1YCOPKpdmWzeWUslYQ92SXGsrvYiPUktioDAv2
	 N7P95DgpNANYpO8v3oQKtkWeuzx9ai2JElaTBsYoM7graMiAHR2j/ftPSV3Wfgu9WtNZj
	 N4j7Ym9bXNbhIEpQ9iq6QckQSpBhmk5gMzHvlQJDFXmH9El+Nr6TzOyWdsE3f20HAAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=T3owKQkL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011012.outbound.protection.outlook.com [52.103.1.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E879606A327
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 16:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E879606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=T3owKQkL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDFUS5P5HilqMaoPOY8rD+RHbAVMKmS/P+PqtLPgqw0viNYvByPGyZOrq4gst8iJ7ox43v/rQpYzVPjTAUi2j8uIW5FjbMnTa7knMWAGGpVsfJXjk5KiGl9I9lLOOLHKc3JwUeTuAmSx4GDbuTMbm+08tOtnnU/OLV095ki/O+eHT/l56ESvWSBz4Cx3tVT2Ahg+BZT97QpJSbVFFU79JY/c1vyIuesxZIBFtqkC2Q3FS2BjXwI9zlmji1LcdOLNGTMDDVoPGoFQawnlaS9d7oUqu2SsFJunzqxhlq4BGeURTYR3xq555wfaMOPZRDH67m/EWaw6ERb0aGcUetA44A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=LDr5KfOyzl+tTcnwVKQLKZsE68yIVzVOGyM8lt0xLd4=;
 b=h0bNHzxPzQKMPTOuEGb9UUwlw7jC7uUQOJ9y7mqL8/SGc1WuFZRT0eAYu4mRlTQ5RyvSXh1PHKwjRc9oX8NaOVitHHgDYn8HaSQWbz/HEd+7UM/ZHRr5sz4MChOK9kaebvXTLbY8er8WfErdOyQp3KcYXH0T9iw0fkj+lwiCB83KBytDo8z1XmYdoyyF42p+6jDf4DvWY7HEI1TwKFKFEe5nuqWYkC+5em12HwXcMdImK4sJA2IMf90p/zT4hJ32fIg8IWgNe9nypmjplY+Au1kVBvBHboldY/zsyPyD0TtDamN2SQtX68MBdkQatJuZCax2dl8aPVtxObLO+FFl8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LDr5KfOyzl+tTcnwVKQLKZsE68yIVzVOGyM8lt0xLd4=;
 b=T3owKQkLyd2bzjsf1dTTCqNS9bjNqTHv+F6iskt6KyOVh0kmUma7lmSVDpJO4gIwsCpC6mhdOYOlhbaGRIFiRHjZCHMYP7D8BrerTJcbqQDTTq4hpKpZuZP9z20FO6XTwojLTUt6Y9L0MXnrghM/pNJWtcnshadf5cucOahYnUkgPMcefnZJ40W5fB6beZJ2WZuy+Jmh+zdw4GY6VBtPDukeJl0d2ZBZ/g8hvWYNeLcjTTui97ZEJhNFXe87NrU3lSg84Aqe0JVyPJiu3Yw6rpoKQLJeAoujU3zwR7WzR97AqhbxuN6SVyOCpyXtniZQCnvTMX17cCY7U2noDjQW0g==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by SN7PR05MB7632.namprd05.prod.outlook.com (2603:10b6:806:10f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:31:48 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:31:48 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Mikulas Patocka <mpatocka@redhat.com>, Damien Le Moal
	<dlemoal@kernel.org>, Alasdair Kergon <agk@redhat.com>, Mike Snitzer
	<snitzer@kernel.org>, Benjamin Marzinski <bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] dm zoned: tidy up the variables in dmz_lookup_secondary_sb()
Thread-Topic: [PATCH] dm zoned: tidy up the variables in
 dmz_lookup_secondary_sb()
Thread-Index: AQHdgnqgL5WPIsc95kuznys/BDk7ew==
Date: Wed, 2 Dec 2026 16:31:48 +0000
Message-ID: <20261202163146.843368-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|SN7PR05MB7632:EE_
x-ms-office365-filtering-correlation-id: 3048abeb-1913-4e6e-fc1b-08df5091c2f1
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|22091999003|15080799012|24021099003|12121999013|38102599003|4140399003|25010399006|19110799012|8060799015|8062599012|31061999003|5062599005|51005399006|12091999003|10035399007|1602099012|40105399003|26121999007|102099032|4302099013|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?b2dxSXF0dzY5TmRrUWZLTlNkKzRsSTE2S3BzOTFIc2phOEFYU2xQc2V2K3h1?=
 =?utf-8?B?RmhyQ2xjTlZQWXZYejdBdjk3SG9uNTljZC9PVytkUWg1cFlWc2NCT0duQUdI?=
 =?utf-8?B?WUc2TjVFTkZjSFFDUkVMeHVvVGU2NWtFeDd0MU1wak5wSU5OOElyam1JMjhR?=
 =?utf-8?B?UCtsMnA2QnNMby9nRy93VkpFYklOYWh3QjJnUFVTS0h0dTZJdERUNXJKZ0oy?=
 =?utf-8?B?NjQ2NkhuVGlYY01GRXUrRVdrZHZ2NGRUZ3pmWkpNNVo2NkxzbDBsS3ZvdG1D?=
 =?utf-8?B?NStaN1VycG5PdmJPbEd5VVpOWDkrMDd2LzdpbU5FRVhKU01MRnlJc2pMWXFj?=
 =?utf-8?B?WlZVeWRBZVg0SENncWhMVDJ2bnM4b0x0elJGaDFsbDRSVmJIMjNNcW8zcnNU?=
 =?utf-8?B?cEVYSnQ3bkZUeHZlMzkrd1hQSFRJSWE5MzdncDhHamFVUk9QVCtseThReC9K?=
 =?utf-8?B?cUlzMnB3R1QxYjhhRjd4b01FOCsrVzc3dlJXOHVQWVlBVEdOTUsrM2xOOUR1?=
 =?utf-8?B?VXVhYldyZWs0SW9ibzFVZXJGaW40ampid2JJQ21iQnRwR2pFS2lRRE1RNXc5?=
 =?utf-8?B?S2FKUGFJOGducWpNVWhFbVBHU2UwSmgweDdQUjUrY2VJZDlXT1pVVVg3dUxz?=
 =?utf-8?B?WFhTa2FxT0piOG9wenlFRHVjRlpVR0krbW5xN1ZhdmV2UVBzbmtCT3pwNUR3?=
 =?utf-8?B?aEtvQUdrbFlyQU00LzZkTFljRVZQRE5NbGdmVUg4cm1xdG0vazBOUTNVU2Zo?=
 =?utf-8?B?N0taZFFmUkpVekNrc3dGMHpNK0ZPVUJIbTJRUm5zUWZWOWU0bWRNbkdOVllC?=
 =?utf-8?B?aDliMVd6RVdLdlNuUklLNzN5RHZicVFpdG9sZlBEek9SNFdLcXNUQVBCMEho?=
 =?utf-8?B?cWJuNTdKbFJRWHBZSXoxaVBxK3F0NWptWXBZdXZlYkhKcnVOOHptNlk3S1Rj?=
 =?utf-8?B?UFNQQ1l2YUF4UHdIRzBjdjdkaDBydEUrQzFWK3FiMlE0bzMydDJDSlo4YlVU?=
 =?utf-8?B?Smx0WTZVSENEMzU5K0IrdEMwZHhJUTNHU21oZ29TZVhyMEtjVDFWejlDMnNS?=
 =?utf-8?B?L2ZsSDQ5OW9iU0VHTTJDRWMwRkVVWkc4dWFBeUJxK1N5d3ZqdDFaZDZWUEV6?=
 =?utf-8?B?RHh0SllTdTN3UGxraGp6UVVzcm13Zk01L2RjWm9QNmhEQ1BoV2lIc2xpSWN6?=
 =?utf-8?B?Z0kvNytqQUhvTmJwbkRKY0k1ZWk3amZObmkyMWlzdHdYb21XMXYrM0MvK0tV?=
 =?utf-8?B?Z2xIZ1NNQUxUaDgxVXdVUUdpVlBWRnk4V2ZTTG9MYzBSdXg1T0YwM3FlL2dY?=
 =?utf-8?B?K0t2WXpJZjByZ3lER1pzd0hwa0IwMU5tVGd4aER1b3hXMk5DWkdwZjcwSVNt?=
 =?utf-8?B?OWFHZzlTVEFPcnUvS2hZVFZYWENlYlpzV1M3TWxpYWJ0WGpSS2xLeXlsM3NG?=
 =?utf-8?B?N2FGS1BHV25ETGE0L2tPZ21KS0YvcUVQWUJYTTFndEc1bCtBdWdTUXROdTlk?=
 =?utf-8?B?amFqSklXTE1hWmtCUVNIVEtUTXZyR0txSndRMGltaGEwb1RJcGZkQUNXWWZW?=
 =?utf-8?B?VmgySFVuZlFvNys4RUc4WXJHTVFybDB0Q1FMSlNWTG9teFd5Zm02TUIrWjBV?=
 =?utf-8?B?OFQ2MmRQOFNpMUlZQ1pCVlpxUnlkUnc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZXFRL2VocG9nMVlDZXhCQ1NFc0FmSkU5UmpBUEFnWHc0MlBXYlF3VFA2U1Z4?=
 =?utf-8?B?VnppcndWSTRKUFk0aGtlOXVQS1J4U1k0S09URFE4dzV0KzZ3bVJWSU96MGdw?=
 =?utf-8?B?V2tIbklQdU1CclNyRTZUOWFvdmlpVGNVbjFGcUFPS1lSQ3B0cFk4UlpwRmpH?=
 =?utf-8?B?RVk0WWtNQ21LVVA1eG5ZVEtOWk1LVHRiaWFrZEw4ZlZGWXlhMVE3U3IzNkdE?=
 =?utf-8?B?bmVzeDNFSW1SZGd1SEJjQm1hT1hHcWRiVGNZOG95NGREbTEyU2tPTkdvV29a?=
 =?utf-8?B?WUhsUUFuQmpxNmQyclFNSjdzckdtWklSOHBJNER5NXhSWVFBY1ZXbEZiWmxk?=
 =?utf-8?B?L1BkSTFaVE1zZFZnZ0h2ZmFLUEZZMDZpOWdxdXJJQi9BZEhReUhWUnN4Q2wr?=
 =?utf-8?B?QzJNRTdFZjlxcUMyMkNnL0JBSmp0YUJFNzAxenJPelhIY3ZzNWpEZHdFb2w4?=
 =?utf-8?B?c0NnL3dLdDZodG1hTXVZZnNlZ21KT3VHckl5TTRzNjFicHVtZlhIRDlOb2N5?=
 =?utf-8?B?Rm01aC94UUJaYlJodVdYdUFiZXp2Q1hheGp3WHVYQ2hsQWVhUG8yVWRTTXVY?=
 =?utf-8?B?NUhRdWp4Q2xjbGZ1V21EbEVCaERtNG5hTk5hSE9hMlU5czlOQ29FL2pLTzBT?=
 =?utf-8?B?N2VKQ0JUTG9La1ZrU3UxUWdEYWRnRkl4S0NrdUhOM1RkRzZQRWJlN3ZwQ3Vp?=
 =?utf-8?B?SDF0azhaeWJ4dWJLeFhxYTVyc3pPNmFVVDFuR1ZYSTR5dCtFMXY2enRSYUpC?=
 =?utf-8?B?aFlONFlEQUNESXpXdnI5UUYrK01PRFA1Y1haQVJLYXNMWlp4VGcxVHZZUmJu?=
 =?utf-8?B?MDZ3TCtSYTRFTS9SdUhwWkh3OUlxL2JOZ1Q4bW9UekZFVkNoUk5KaHNaTzRu?=
 =?utf-8?B?V2EyZmNMZjlOSzI1QThib1oySzU3eGJaY045QlRVdjBiNGM0R0VJL2ZxQjNt?=
 =?utf-8?B?TnBNMC9tVHRDeGNZdXU2NmFTK0hKamVrQ3llaDRwQVdlSnowSEtmOUR0UWFX?=
 =?utf-8?B?Mkk1M08zUGIwemk5WHo2SjR2Qlg4c3hBOUJoWUtQdnVlU3czVEFVVjZKMUo2?=
 =?utf-8?B?Zmw0WG1Sam5vVFhBVlp0VzN2aEFNTWhKRzRnOFZvR0JBRXRRQ2hsRWNzQ2pN?=
 =?utf-8?B?ek9xRExqVjVpZEZTbEtsaHlFaXJUS1J0RmtjQ2ZTR0U3U2Vhb0xZcDZEVXJY?=
 =?utf-8?B?dDVuVloxVFMza3RLSlRZNFlSRCs5Q0NCZGpnaHVyV3hCTEtZclZMTFIybEZu?=
 =?utf-8?B?QkJiVjdtVGZrc21pazVPYjE1THpkQUprL0ZDV1FBL2tnNENEOWtNNjg4MzNo?=
 =?utf-8?B?VjlpU3JaTllpdHArc3ZMYlR5d3UvQ2dza3NUaWpXaTQrdkFHOW15dkdZRHAr?=
 =?utf-8?B?UzF0VnZnNUhnZmpyR3FaMGdzcjIrZjV0WFhLaFgrKzdTM2xwNFQ4ZzQwRWta?=
 =?utf-8?B?alp2RTBQSHJFTWdyeW4vQmdvSFRxenR6NitxV2MwSEsrbHlVMnBtMzlWbjg1?=
 =?utf-8?B?Y2RseUNjeE1lRXlIY3dpVlgwekhQTElNa3BEbTl4SkVPaDhvVkI5VHFXRHhO?=
 =?utf-8?B?dXNjSTBQdEZsZDZNMVAyVkNYN0VLSy9KL3FSSUdBelNkY0pFMkY2c2FjR1NB?=
 =?utf-8?B?RE1PMjA0SFJaUTJRMXNCYU5nUFZxamUwUmNpQlpiUnUrV3pGcXB0ckRkYjhv?=
 =?utf-8?B?aWNvbWZQcUZVeG4yR2p6cmdTZ2YxdEdodU9sbTc4MXlYWnBNZHBtOUdtOEFQ?=
 =?utf-8?B?M3hJMEhxSkNIbVVzNmZNL0FmS0F3dm96eTR6bkhsS2JlWFgycEJxVjRZS25R?=
 =?utf-8?B?VStSRDAwYlpkeFkvZXdEd1htKzlMS1ovbTBNLzJwMXN0ZW5UUEsyS2hsNU8r?=
 =?utf-8?Q?dr1mdDvaVFL5d?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3048abeb-1913-4e6e-fc1b-08df5091c2f1
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:31:48.0532
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR05MB7632

RGVjbGFyZSBpIHRvZ2V0aGVyIHdpdGggbnJfem9uZXMsIGFuZCBzZXQgbnJfem9uZXMgd2l0aCBh
biBpZiBzdGF0ZW1lbnQKYWZ0ZXIgdGhlIGRlY2xhcmF0aW9ucyBpbnN0ZWFkIG9mIGEgY29uZGl0
aW9uYWwgZXhwcmVzc2lvbiBpbiBpdHMKaW5pdGlhbGl6ZXIuCgpObyBmdW5jdGlvbmFsIGNoYW5n
ZS4KClN1Z2dlc3RlZC1ieTogRGFtaWVuIExlIE1vYWwgPGRsZW1vYWxAa2VybmVsLm9yZz4KTGlu
azogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZG0tZGV2ZWwvMTdmMGU5YzYtODU2Yi00ODE0LTgx
YzAtMzg4NzQzZTBmZDU4QGtlcm5lbC5vcmcvClNpZ25lZC1vZmYtYnk6IFlpbmdqaWUgV2FuZyA8
eC1wcm9mZXNzb3JAb3V0bG9vay5jb20+Ci0tLQpEYW1pZW4ncyByZXZpZXcgb2YgMy8zIGNhbWUg
YWZ0ZXIgdGhlIHNlcmllcyB3YXMgYXBwbGllZCB0byBmb3ItbmV4dCwKc28gdGhpcyBnb2VzIG9u
IHRvcCBvZiBjb21taXQgMmVlNzhlOTZjYTE4ICgiZG0gem9uZWQ6IGZpeCB0aGUgc2VhcmNoCmZv
ciB0aGUgc2Vjb25kYXJ5IHN1cGVyYmxvY2siKS4gIEZlZWwgZnJlZSB0byBmb2xkIGl0IGludG8g
dGhhdCBjb21taXQKaW5zdGVhZC4KCiBkcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMgfCA5
ICsrKysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMgYi9kcml2ZXJz
L21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKaW5kZXggNjg3NTczYmJjMDkxLi4xZWFlMTkyNjQ5ODEg
MTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYworKysgYi9kcml2ZXJz
L21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKQEAgLTExMjUsMTEgKzExMjUsMTQgQEAgc3RhdGljIGlu
dCBkbXpfcmVhZF9zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6bWQsIHN0cnVjdCBkbXpfc2IgKnNi
LCBpbnQgc2V0KQogICovCiBzdGF0aWMgaW50IGRtel9sb29rdXBfc2Vjb25kYXJ5X3NiKHN0cnVj
dCBkbXpfbWV0YWRhdGEgKnptZCkKIHsKLQl1bnNpZ25lZCBpbnQgbnJfem9uZXMgPSB6bWQtPm5y
X2RldnMgPiAxID8gem1kLT5ucl9jYWNoZV96b25lcyA6Ci0JCQkJCQkgICB6bWQtPm5yX3JuZF96
b25lczsKKwl1bnNpZ25lZCBpbnQgbnJfem9uZXMsIGk7CiAJc3RydWN0IGRtel9tYmxvY2sgKm1i
bGs7CiAJdW5zaWduZWQgaW50IHpvbmVfaWQgPSB6bWQtPnNiWzBdLnpvbmUtPmlkOwotCXVuc2ln
bmVkIGludCBpOworCisJaWYgKHptZC0+bnJfZGV2cyA+IDEpCisJCW5yX3pvbmVzID0gem1kLT5u
cl9jYWNoZV96b25lczsKKwllbHNlCisJCW5yX3pvbmVzID0gem1kLT5ucl9ybmRfem9uZXM7CiAK
IAkvKiBBbGxvY2F0ZSBhIGJsb2NrICovCiAJbWJsayA9IGRtel9hbGxvY19tYmxvY2soem1kLCAw
KTsKCmJhc2UtY29tbWl0OiAyZWU3OGU5NmNhMTg5NGNiZmUwMGVmZjFlNGZmMjRhOTMyMTUzMzdm
Ci0tIAoyLjQzLjAKCg==
